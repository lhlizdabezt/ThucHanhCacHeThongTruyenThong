root = 'D:/ThucHanhCacHeThongTruyenThong';
addpath(fullfile(root,'MATLAB_SImulink_Files','Bai2'));
models = {'Bai2','Bai2_Suppressed_Carrier','Bai2_SSB','Bai2_AM_Co_Nhieu'};
for k=1:numel(models)
    mdl=models{k}; load_system(mdl); fprintf('\nMODEL %s\n',mdl);
    blocks=find_system(mdl,'SearchDepth',1,'Type','Block');
    for j=1:numel(blocks)
        b=blocks{j}; bt=get_param(b,'BlockType');
        if strcmp(bt,'Sin')
            fprintf('%s A=%s Bias=%s f=%s phase=%s Ts=%s\n',get_param(b,'Name'),get_param(b,'Amplitude'),get_param(b,'Bias'),get_param(b,'Frequency'),get_param(b,'Phase'),get_param(b,'SampleTime'));
        elseif strcmp(bt,'Reference')
            fprintf('REF %s\n',get_param(b,'Name'));
            if contains(get_param(b,'Name'),'Filter')
                ud=get_param(b,'UserData');disp(ud);
                if isstruct(ud), disp(fieldnames(ud)); end
            else
                mn=get_param(b,'MaskNames');mv=get_param(b,'MaskValues');
                for q=1:numel(mn),fprintf('  %s=%s\n',mn{q},mv{q});end
            end
        end
    end
    fprintf('Solver=%s Type=%s Step=%s Stop=%s\n',get_param(mdl,'Solver'),get_param(mdl,'SolverType'),get_param(mdl,'FixedStep'),get_param(mdl,'StopTime'));
    close_system(mdl,0);
end
