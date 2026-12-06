%% Xuất sơ đồ Simulink, ảnh Scope và Spectrum Analyzer của Lab 02
clear; close all; clc;
sourceDir=fileparts(mfilename('fullpath'));
root=fileparts(fileparts(fileparts(sourceDir)));
outdir=fullfile(root,'reports','Lab02','assets','native');
if ~isfolder(outdir),mkdir(outdir);end
addpath(fullfile(root,'MATLAB_SImulink_Files','Bai2'));
load(fullfile(root,'reports','Lab02','assets','simulation_data.mat'),'signals');
rpt=slreportgen.report.Report(fullfile(root,'tmp','qa','Lab02','scope-capture'),'html');
rpt.Debug=true;open(rpt);
models={'Bai2','Bai2_Suppressed_Carrier','Bai2_SSB','Bai2_SSB','Bai2_AM_Co_Nhieu','Bai2'};
ids={'fc','sc','ssb_original','ssb_lsb','noise','fc_mu05'};
manifest=struct('id',{},'kind',{},'model',{},'file',{});
for k=1:numel(models)
 mdl=models{k};id=ids{k};load_system(mdl);
 fs=50000;if contains(id,'sc') || contains(id,'ssb'),fs=100000;end
 set_param(mdl,'SolverType','Fixed-step','Solver','FixedStepDiscrete','FixedStep',num2str(1/fs,17));
 if strcmp(id,'ssb_lsb')
  fil=findNamed(mdl,'Digital','Design1');
  b=fir1(200,10000/(fs/2),'low',hamming(201),'scale');
  set_param(fil,'LinkStatus','inactive');ud=get_param(fil,'UserData');ud.current_filt=dfilt.dffir(b);
  set_param(fil,'UserData',ud);
  inner=find_system(fil,'LookUnderMasks','all','BlockType','DiscreteFir');
  set_param(inner{1},'Coefficients',mat2str(b,17));
 elseif strcmp(id,'fc_mu05')
  set_param([mdl '/Sine Wave1'],'Amplitude','2.5');
  set_param([mdl '/Sine Wave2'],'Amplitude','2');
 end
 bs=find_system(mdl,'SearchDepth',1,'Type','Block');scopes={};
 for j=1:numel(bs)
  name=get_param(bs{j},'Name');
  if contains(name,'Spectrum') || startsWith(name,'Scope')
   c=get_param(bs{j},'ScopeConfiguration');c.OpenAtSimulationStart=false;c.Visible=false;
   if startsWith(name,'Scope')
    c.Position=[50 50 1400 780];c.AxesScaling='Auto';c.ShowLegend=true;
    c.DisplayFullPath=false;c.YLabel='V';
    if strcmp(name,'Scope2') && (strcmp(id,'ssb_lsb') || strcmp(id,'noise'))
     c.AxesScaling='Manual';c.ActiveDisplay=1;c.YLimits=[-1.2 1.2];
     c.ActiveDisplay=2;if strcmp(id,'ssb_lsb'),c.YLimits=[-0.3 0.3];else,c.YLimits=[-0.8 0.8];end;
     c.ShowLegend=true;c.YLabel='V';c.ActiveDisplay=1;
    end
    if fs==100000,c.TimeSpan='.004';else,c.TimeSpan='.02';end
    scopes{end+1}=bs{j};
   end
  end
 end
 print(['-s' mdl],'-dpng','-r250',fullfile(outdir,[id '_model.png']));
 manifest(end+1)=entry(id,'Simulink diagram',mdl,[id '_model.png']);
 fprintf('DIAGRAM_DONE %s\n',id);
 rng(22207056,'twister');sim(mdl,'StopTime','.2','ReturnWorkspaceOutputs','on');drawnow;
 fprintf('SIM_DONE %s\n',id);
 for j=1:numel(scopes)
  name=get_param(scopes{j},'Name');
  sr=slreportgen.report.ScopeSnapshot(scopes{j});
  sr.SnapshotFormat='png';sr.Scaling='custom';sr.Width='1600px';sr.Height='900px';
  sr.ForceOpenClosedScope=true;sr.PreserveBackgroundColor=true;
  img=getSnapshotImage(sr,rpt);file=[id '_' lower(name) '.png'];
  copyfile(img,fullfile(outdir,file));
  manifest(end+1)=entry(id,'Simulink Scope',mdl,file);
  fprintf('SCOPE_DONE %s %s\n',id,name);
 end
 close_system(mdl,0);
end
close(rpt);
% Dùng Spectrum Analyzer của MATLAB cho dữ liệu tại các điểm đo Simulink.
% Bộ xuất trực tiếp khối Spectrum Analyzer có thể chờ giao diện ở R2025b.
cases={ 'fc','Bai2',50000; 'sc','Bai2_Suppressed_Carrier',100000; ...
 'ssb_original','Bai2_SSB',100000; 'ssb_lsb','SSB_LSB',100000; ...
 'noise','Bai2_AM_Co_Nhieu',50000; 'fc_mu05','FC_mu05',50000 };
for k=1:size(cases,1)
 id=cases{k,1};a=signals.(cases{k,2});fs=cases{k,3};
 if startsWith(id,'ssb'),names={'s','u','v','z'};
 elseif strcmp(id,'noise'),names={'s','r','v','z'};
 else,names={'s','v','z'};end
 for j=1:numel(names)
  sa=spectrumAnalyzer('SampleRate',fs,'PlotAsTwoSidedSpectrum',true, ...
   'SpectrumType','Power','SpectrumUnits','dBm','ReferenceLoad',1, ...
   'RBWSource','Property','RBW',50,'Position',[50 50 1400 780]);
  sa(a.(names{j}));drawnow;
  f=printToFigure(sa,Visible=false);file=[id '_spectrum' num2str(j) '.png'];
  exportgraphics(f,fullfile(outdir,file),'Resolution',180);close(f);release(sa);clear sa;
  manifest(end+1)=entry(id,'MATLAB Spectrum Analyzer from Simulink samples',cases{k,2},file);
  fprintf('SPECTRUM_DONE %s %d\n',id,j);
 end
end
fid=fopen(fullfile(outdir,'manifest.json'),'w','n','UTF-8');
fprintf(fid,'%s',jsonencode(manifest,PrettyPrint=true));fclose(fid);
fprintf('NATIVE_CAPTURE_QA=PASS; %d images\n',numel(manifest));
function s=entry(id,kind,model,file)
 s=struct('id',id,'kind',kind,'model',model,'file',file);
end
function path=findNamed(mdl,a,b)
 bs=find_system(mdl,'SearchDepth',1,'Type','Block');path='';
 for q=1:numel(bs)
  n=get_param(bs{q},'Name');if contains(n,a)&&contains(n,b),path=bs{q};return;end
 end
 assert(~isempty(path));
end
