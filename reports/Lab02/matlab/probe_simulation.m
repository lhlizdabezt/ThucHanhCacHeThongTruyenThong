root='D:/ThucHanhCacHeThongTruyenThong';addpath(fullfile(root,'MATLAB_SImulink_Files','Bai2'));
models={'Bai2','Bai2_Suppressed_Carrier','Bai2_SSB','Bai2_AM_Co_Nhieu'};
filters=struct;
for k=1:numel(models)
 mdl=models{k};load_system(mdl);fprintf('\nMODEL %s\n',mdl);
 bl=find_system(mdl,'SearchDepth',1,'Type','Block');
 for j=1:numel(bl)
  b=bl{j};name=get_param(b,'Name');
  if contains(name,'Filter')
   ud=get_param(b,'UserData');co=ud.current_filt.Numerator;
   ff=matlab.lang.makeValidName(name);filters.(mdl).(ff)=struct('Fs',ud.currentFs,'Numerator',co);
   fprintf('%s Fs=%d order=%d coeff_sum=%.12g\n',name,ud.currentFs,numel(co)-1,sum(co));
   for fc=[300,2000,9100,10000]
    bb=fir1(numel(co)-1,fc/(ud.currentFs/2),'low',hamming(numel(co)),'scale');
    fprintf('Fc=%d max_delta=%.3g\n',fc,max(abs(bb-co)));
   end
   if k==3 && contains(name,'Design1')
    sb=find_system(b,'LookUnderMasks','all','FollowLinks','on','Type','Block');
    for h=1:numel(sb),fprintf('INTERNAL %s TYPE %s\n',sb{h},get_param(sb{h},'BlockType'));disp(get_param(sb{h},'DialogParameters'));end
   end
  end
 end
 if k==1
  port=get_param([mdl '/Product1'],'PortHandles');
  sink=add_block('simulink/Sinks/To Workspace',[mdl '/Report_Log'],'VariableName','report_signal','SaveFormat','Timeseries','MaxDataPoints','inf');
  pin=get_param(sink,'PortHandles');add_line(mdl,port.Outport(1),pin.Inport(1));
  try
   out=sim(mdl,'StopTime','0.01','ReturnWorkspaceOutputs','on');
   disp(out.report_signal.Time(1:5));disp(out.report_signal.Data(1:5));fprintf('SIM_OK\n');
  catch e
   fprintf('SIM_ERROR %s\n',getReport(e,'extended'));
  end
 end
 close_system(mdl,0);
end
fid=fopen(fullfile(root,'reports','Lab02','assets','original_filters.json'),'w');fprintf(fid,'%s',jsonencode(filters));fclose(fid);
