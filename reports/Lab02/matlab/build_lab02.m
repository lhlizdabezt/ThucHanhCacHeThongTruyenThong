%% Bao cao Lab 02: mo phong va kiem tra bang MATLAB R2025b
clear; close all; clc;
sourceDir = fileparts(mfilename('fullpath'));
root = fileparts(fileparts(fileparts(sourceDir)));
outdir = fullfile(root,'reports','Lab02','assets');
addpath(fullfile(root,'MATLAB_SImulink_Files','Bai2'));
set(groot,'defaultFigureVisible','off','defaultAxesFontName','Times New Roman', ...
 'defaultTextFontName','Times New Roman','defaultAxesFontSize',13, ...
 'defaultTextFontSize',13,'defaultAxesTitleFontSizeMultiplier',1, ...
 'defaultAxesLabelFontSizeMultiplier',1,'defaultLegendFontSize',13, ...
 'defaultTextInterpreter','none','defaultLegendInterpreter','none');
results=struct; signals=struct; filters=struct;
models={'Bai2','Bai2_Suppressed_Carrier','Bai2_SSB','Bai2_AM_Co_Nhieu'};
for k=1:4
 mdl=models{k};load_system(mdl);fs=50000;if k==2 || k==3,fs=100000;end
 set_param(mdl,'SolverType','Fixed-step','Solver','FixedStepDiscrete','FixedStep',num2str(1/fs,17));
 blocks=find_system(mdl,'SearchDepth',1,'Type','Block');
 fn={};
 for j=1:numel(blocks)
  name=get_param(blocks{j},'Name');
  if contains(name,'Filter')
   ud=get_param(blocks{j},'UserData');co=ud.current_filt.Numerator;
   id=matlab.lang.makeValidName(name);filters.(mdl).(id)=struct('Fs',fs,'b',co);
   fn{end+1}=blocks{j};
  end
 end
 src={ [mdl '/Sine Wave1'],[mdl '/Product1'],[mdl '/Product2'] };
 names={'m','s','v'};
 if k==3
  src=[src,{findNamed(mdl,'Digital','Design1'),findNamed(mdl,'Digital','Design2')}];names=[names,{'u','z'}];
 else
  src=[src,{findNamed(mdl,'Digital','Design')}];names=[names,{'z'}];
 end
 if k==4,src=[src,{findNamed(mdl,'AWGN','Channel')}];names=[names,{'r'}];end
 for j=1:numel(src),tap(mdl,src{j},names{j});end
 rng(22207056,'twister');simout=sim(mdl,'StopTime','0.2','ReturnWorkspaceOutputs','on');
 data=extractSignals(simout,names,.2);signals.(mdl)=data;
 fprintf('SIM_OK %s samples=%d\n',mdl,numel(data.t));
 if k==1
  expected=(5+sin(2*pi*200*data.t)).*sin(2*pi*5000*data.t);
  assert(max(abs(data.s-expected))<1e-9);
  set_param([mdl '/Sine Wave1'],'Amplitude','2.5');
  set_param([mdl '/Sine Wave2'],'Amplitude','2');
  simout=sim(mdl,'StopTime','0.1','ReturnWorkspaceOutputs','on');
  signals.FC_mu05=extractSignals(simout,names,.1);
 elseif k==3
  b=fir1(200,10000/(fs/2),'low',hamming(201),'scale');
  fil=findNamed(mdl,'Digital','Design1');
  set_param(fil,'LinkStatus','inactive');ud=get_param(fil,'UserData');ud.current_filt=dfilt.dffir(b);
  set_param(fil,'UserData',ud);
  inner=find_system(fil,'LookUnderMasks','all','BlockType','DiscreteFir');
  set_param(inner{1},'Coefficients',mat2str(b,17));
  simout=sim(mdl,'StopTime','0.2','ReturnWorkspaceOutputs','on');
  signals.SSB_LSB=extractSignals(simout,names,.2);
  check=filter(b,1,signals.SSB_LSB.s);
  assert(max(abs(check-signals.SSB_LSB.u))<1e-9);
  filters.SSB_LSB=struct('Fs',fs,'b',b);
 end
 close_system(mdl,0);
end
% Dap ung bo loc tai cac tan so can doi chieu.
results.FC_filter=response(filters.Bai2.DigitalFilterDesign.b,50000,[200 300 9800 10000 10200]);
results.SC_filter=response(filters.Bai2_Suppressed_Carrier.DigitalFilterDesign.b,100000,[1000 2000 19000 21000]);
results.SSB_trial_filter=response(filters.Bai2_SSB.DigitalFilterDesign1.b,100000,[9000 9100 10000 11000]);
results.SSB_LSB_filter=response(filters.SSB_LSB.b,100000,[9000 10000 11000]);
results.SSB_reject_dB=20*log10(results.SSB_LSB_filter.gain(1)/results.SSB_LSB_filter.gain(3));
a=signals.Bai2_AM_Co_Nhieu;n=a.r-a.s;
results.noise=struct('seed',22207056,'samples',numel(n),'Ps',mean(a.s.^2),'Pn',mean(n.^2), ...
 'Pr',mean(a.r.^2),'cross_term',2*mean(a.s.*n),'SNR_empirical_dB',10*log10(mean(a.s.^2)/mean(n.^2)), ...
 'Ps_theory',.25,'Pn_theory',1,'Pr_theory',1.25,'SNR_theory_dB',10*log10(.25));
assert(abs(results.noise.Ps-.25)<1e-10);
assert(abs(results.noise.Pr-results.noise.Ps-results.noise.Pn-results.noise.cross_term)<1e-12);
results.simulink_version=version;results.source_models=models;
results.FC_peaks=measurePeaks(signals.Bai2.s,50000,[4800 5000 5200]);
results.FC_mixer_peaks=measurePeaks(signals.Bai2.v,50000,[0 200 9800 10000 10200]);
results.SC_peaks=measurePeaks(signals.Bai2_Suppressed_Carrier.s,100000,[9000 11000]);
results.SC_mixer_peaks=measurePeaks(signals.Bai2_Suppressed_Carrier.v,100000,[1000 19000 21000]);
results.SSB_trial_peaks=measurePeaks(signals.Bai2_SSB.u,100000,[9000 11000]);
results.SSB_LSB_peaks=measurePeaks(signals.SSB_LSB.u,100000,[9000 11000]);
results.SSB_out_peaks=measurePeaks(signals.SSB_LSB.z,100000,[1000 19000 21000]);
% Do thi thoi gian.
a=signals.Bai2;idx=a.t<=.02;
f=newfig(9);tl=tiledlayout(3,1,'TileSpacing','compact','Padding','compact');
nexttile;plot(a.t(idx)*1000,a.m(idx),'Color',[0 .3 .7]);ylabel('V');title('Tín hiệu thông tin');grid on;
nexttile;plot(a.t(idx)*1000,5+a.m(idx),'Color',[0 .3 .7]);ylabel('V');title('Đầu ra Add');grid on;
nexttile;plot(a.t(idx)*1000,a.s(idx),'Color',[0 .3 .7]);hold on;
plot(a.t(idx)*1000,5+a.m(idx),'--','Color',[.8 .2 .1]);plot(a.t(idx)*1000,-5-a.m(idx),'--','Color',[.8 .2 .1]);
ylabel('V');xlabel('Thời gian (ms)');title('Tín hiệu AM và hai đường bao');grid on;savefigsvg(f,outdir,'fc_scope');
f=newfig(6);stem([4.8 5 5.2],[.5 5 .5],'filled','Color',[0 .3 .7]);xlim([4.5 5.5]);ylim([0 5.5]);grid on;xlabel('Tần số (kHz)');ylabel('Biên độ (V)');savefigsvg(f,outdir,'fc_spectrum');
f=newfig(6);stem([0 .2 9.8 10 10.2],[2.5 .5 .25 2.5 .25],'filled','Color',[0 .3 .7]);xlim([-.4 10.8]);ylim([0 2.8]);grid on;xlabel('Tần số (kHz)');ylabel('Biên độ (V)');savefigsvg(f,outdir,'fc_mixer');
f=filterfig(filters.Bai2.DigitalFilterDesign.b,50000,2500);savefigsvg(f,outdir,'fc_filter');
a=signals.FC_mu05;idx=a.t<=.02;env=2*(5+a.m(idx));
f=newfig(7);plot(a.t(idx)*1000,a.s(idx),'Color',[0 .3 .7]);hold on;
plot(a.t(idx)*1000,env,'--','Color',[.8 .2 .1]);plot(a.t(idx)*1000,-env,'--','Color',[.8 .2 .1]);grid on;xlabel('Thời gian (ms)');ylabel('Điện áp (V)');ylim([-16 16]);savefigsvg(f,outdir,'fc_mu05');
a=signals.Bai2_Suppressed_Carrier;idx=a.t>=.05&a.t<.054;
f=newfig(8);tiledlayout(3,1,'TileSpacing','compact','Padding','compact');
nexttile;plot(a.t(idx)*1000,a.m(idx),'Color',[0 .3 .7]);ylabel('V');title('Tín hiệu thông tin');grid on;
nexttile;plot(a.t(idx)*1000,sin(2*pi*10000*a.t(idx)),'Color',[0 .3 .7]);ylabel('V');title('Sóng mang');grid on;
nexttile;plot(a.t(idx)*1000,a.s(idx),'Color',[0 .3 .7]);ylabel('V');xlabel('Thời gian (ms)');title('Tín hiệu DSB-SC');grid on;savefigsvg(f,outdir,'sc_scope1');
f=newfig(10);tiledlayout(3,1,'TileSpacing','compact','Padding','compact');
nexttile;amplitudePlot(a.s,100000,15000);title('Sau điều chế');
nexttile;amplitudePlot(a.v,100000,25000);title('Sau bộ nhân thu');
nexttile;amplitudePlot(a.z,100000,25000);title('Sau lọc thông thấp');savefigsvg(f,outdir,'sc_spectra');
f=newfig(7);tiledlayout(2,1,'TileSpacing','compact','Padding','compact');
nexttile;plot(a.t(idx)*1000,a.m(idx),'Color',[0 .3 .7]);ylabel('V');title('Thông tin ban đầu');grid on;
nexttile;plot(a.t(idx)*1000,a.z(idx),'Color',[0 .3 .7]);ylabel('V');title('Sau giải điều chế');xlabel('Thời gian (ms)');grid on;savefigsvg(f,outdir,'sc_scope2');
f=filterfig(filters.Bai2_Suppressed_Carrier.DigitalFilterDesign.b,100000,25000);savefigsvg(f,outdir,'sc_filter');
f=newfig(7);[h,fr]=freqz(filters.Bai2_SSB.DigitalFilterDesign1.b,1,8192,100000);plot(fr/1000,20*log10(max(abs(h),1e-8)),'Color',[.8 .2 .1]);hold on;
[h,fr]=freqz(filters.SSB_LSB.b,1,8192,100000);plot(fr/1000,20*log10(max(abs(h),1e-8)),'Color',[0 .3 .7]);
xline(9,':','Color',[.3 .3 .3]);xline(11,':','Color',[.3 .3 .3]);xlim([7 13]);ylim([-85 5]);grid on;xlabel('Tần số (kHz)');ylabel('Độ lợi (dB)');legend('Bậc 30; Fc = 9,1 kHz','Bậc 200; Fc = 10 kHz','Location','southwest');savefigsvg(f,outdir,'ssb_filter_compare');
a=signals.SSB_LSB;
f=newfig(10);tiledlayout(3,1,'TileSpacing','compact','Padding','compact');
nexttile;amplitudePlot(a.u,100000,15000);title('Sau lọc chọn biên LSB');
nexttile;amplitudePlot(a.v,100000,25000);title('Trước lọc giải điều chế');
nexttile;amplitudePlot(a.z,100000,25000);title('Sau lọc giải điều chế');savefigsvg(f,outdir,'ssb_spectra');
idx=a.t>=.05&a.t<.054;
f=newfig(7);tiledlayout(2,1,'TileSpacing','compact','Padding','compact');
nexttile;plot(a.t(idx)*1000,a.m(idx),'Color',[0 .3 .7]);ylabel('V');title('Thông tin ban đầu');grid on;
nexttile;plot(a.t(idx)*1000,a.z(idx),'Color',[0 .3 .7]);ylabel('V');title('Sau giải điều chế LSB');xlabel('Thời gian (ms)');grid on;savefigsvg(f,outdir,'ssb_scope2');
a=signals.Bai2_AM_Co_Nhieu;idx=a.t>=.05&a.t<.07;
f=newfig(10);tiledlayout(3,1,'TileSpacing','compact','Padding','compact');
nexttile;plot(a.t(idx)*1000,a.m(idx),'Color',[0 .3 .7]);ylabel('V');title('Thông tin ban đầu');grid on;
nexttile;plot(a.t(idx)*1000,a.r(idx),'Color',[.4 .4 .4]);ylabel('V');title('Tín hiệu nhận có nhiễu');grid on;
nexttile;plot(a.t(idx)*1000,a.z(idx),'Color',[0 .3 .7]);ylabel('V');title('Sau giải điều chế và lọc');xlabel('Thời gian (ms)');grid on;savefigsvg(f,outdir,'noise_scope');
fid=fopen(fullfile(outdir,'results.json'),'w','n','UTF-8');fprintf(fid,'%s',jsonencode(results,PrettyPrint=true));fclose(fid);
save(fullfile(outdir,'simulation_data.mat'),'signals','filters','results');
fprintf('FINAL_MATLAB_QA=PASS; Ps=%.8f Pn=%.8f SNR=%.8f dB; LSB rejection=%.8f dB\n',results.noise.Ps,results.noise.Pn,results.noise.SNR_empirical_dB,results.SSB_reject_dB);
function path=findNamed(mdl,a,b)
 bs=find_system(mdl,'SearchDepth',1,'Type','Block');path='';
 for q=1:numel(bs),n=get_param(bs{q},'Name');if contains(n,a)&&contains(n,b),path=bs{q};return;end,end
 assert(~isempty(path));
end
function tap(mdl,source,name)
 sink=add_block('simulink/Sinks/To Workspace',[mdl '/LAB02_' name],'VariableName',['log_' name], ...
  'SaveFormat','Timeseries','MaxDataPoints','inf','Decimation','1');
 ph=get_param(source,'PortHandles');pi=get_param(sink,'PortHandles');add_line(mdl,ph.Outport(1),pi.Inport(1),'autorouting','on');
end
function a=extractSignals(out,names,stop)
 a=struct;
 for j=1:numel(names)
  v=out.get(['log_' names{j}]);keep=v.Time<stop-1e-10;a.t=v.Time(keep);a.(names{j})=squeeze(v.Data(keep));
 end
end
function r=response(b,fs,f)
 h=freqz(b,1,2*pi*f/fs);r=struct('frequencies',f,'gain',abs(h),'dB',20*log10(abs(h)),'phase_rad',angle(h));
end
function r=measurePeaks(x,fs,f)
 x=x(round(numel(x)/2)+1:end);n=numel(x);t=(0:n-1)'/fs;g=zeros(size(f));
 for j=1:numel(f),c=abs(sum(x.*exp(-1i*2*pi*f(j)*t))/n);if f(j)~=0,c=2*c;end;g(j)=c;end
 r=struct('frequencies',f,'amplitude',g);
end
function f=newfig(height)
 f=figure('Color','w','Units','centimeters','Position',[2 2 16.5 height], ...
  'PaperUnits','centimeters','PaperPosition',[0 0 16.5 height],'PaperSize',[16.5 height]);
end
function savefigsvg(f,outdir,name)
 set(findall(f,'Type','axes'),'Color','w','XColor','k','YColor','k', ...
  'ZColor','k','GridColor',[.45 .45 .45],'MinorGridColor',[.65 .65 .65]);
 set(findall(f,'Type','text'),'Color','k');
 set(findall(f,'Type','legend'),'Color','w','TextColor','k', ...
  'EdgeColor',[.4 .4 .4]);
 print(f,fullfile(outdir,[name '.svg']),'-dsvg');close(f);
end
function f=filterfig(b,fs,limit)
 f=newfig(6);[h,fr]=freqz(b,1,8192,fs);plot(fr/1000,20*log10(max(abs(h),1e-8)),'Color',[0 .3 .7]);grid on;
 xlim([0 limit/1000]);ylim([-85 3]);xlabel('Tần số (kHz)');ylabel('Độ lợi (dB)');
end
function amplitudePlot(x,fs,limit)
 x=x(round(numel(x)/2)+1:end);n=numel(x);s=abs(fft(x))/n;s=s(1:floor(n/2)+1);s(2:end-1)=2*s(2:end-1);
 fr=(0:floor(n/2))*fs/n;plot(fr/1000,s,'Color',[0 .3 .7]);grid on;xlim([0 limit/1000]);xlabel('Tần số (kHz)');ylabel('V');
end
