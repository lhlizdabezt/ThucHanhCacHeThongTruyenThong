root='D:/ThucHanhCacHeThongTruyenThong';
addpath(fullfile(root,'MATLAB_SImulink_Files','Bai2'));
for mdl={'Bai2','Bai2_Suppressed_Carrier','Bai2_SSB','Bai2_AM_Co_Nhieu'}
 load_system(mdl{1}); fprintf('\nMODEL %s\n',mdl{1});
 bl=find_system(mdl{1},'SearchDepth',1,'Type','Block');
 for j=1:numel(bl)
  b=bl{j}; name=get_param(b,'Name');
  if contains(name,'Filter')
   fprintf('FILTER %s type=%s\n',name,get_param(b,'BlockType'));ud=get_param(b,'UserData');disp(ud);
   if isstruct(ud),disp(fieldnames(ud));end
   disp(get_param(b,'MaskNames'));disp(get_param(b,'MaskValues'));
  elseif contains(name,'AWGN') || contains(name,'Mean')
   fprintf('MASK %s\n',name);mn=get_param(b,'MaskNames');mv=get_param(b,'MaskValues');
   for q=1:numel(mn),fprintf('%s=%s\n',mn{q},mv{q});end
  end
 end
 close_system(mdl{1},0);
end
