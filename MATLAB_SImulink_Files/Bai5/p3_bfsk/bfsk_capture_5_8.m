function bfsk_capture_5_8()
here = fileparts(mfilename('fullpath')); cd(here);
m = 'bfsk_hinh5_8';
for r = [1 0.5]
    bfsk_build_5_8(r);
    tag = strrep(num2str(r),'.','');
    if r==1
        open_system(m); pause(1);
        print(['-s' m],'-dpng','-r200',fullfile(here,'bfsk_so_do_hinh5_8.png'));
    end
    % Scope
    sc = get_param([m '/Scope'],'ScopeConfiguration');
    set_param([m '/Scope'],'OpenAtSimulationStart','on');
    sc.LayoutDimensions=[2 1]; sc.TimeSpan='0.02'; sc.Position=[50 50 900 600];
    sc.ActiveDisplay=1; sc.Title='Du lieu nhi phan (Bernoulli)'; sc.YLimits=[-0.5 1.5];
    sc.ActiveDisplay=2; sc.Title='Sau Raised Cosine Transmit Filter'; sc.YLimits=[-0.5 1.5];
    for s={'Spectrum Analyzer1','Spectrum Analyzer2'}, set_param([m '/' s{1}],'OpenAtSimulationStart','off'); end
    if r==1, shot(m,0.02,{'Scope'},{fullfile(here,'bfsk_58_scope.png')}); end
    set_param([m '/Scope'],'OpenAtSimulationStart','off');
    % Spectrum
    set_param([m '/Spectrum Analyzer1'],'OpenAtSimulationStart','on','PlotAsTwoSidedSpectrum','off','SpectrumUnits','dBW','RBWSource','Property','RBW','10','FrequencyScale','Linear');
    set_param([m '/Spectrum Analyzer2'],'OpenAtSimulationStart','on','PlotAsTwoSidedSpectrum','off','SpectrumUnits','dBW','RBWSource','Property','RBW','100');
    shot(m,2,{'Spectrum Analyzer1','Spectrum Analyzer2'},{fullfile(here,['bfsk_58_spectrum1_r' tag '.png']),fullfile(here,['bfsk_58_spectrum2_r' tag '.png'])});
    for s={'Spectrum Analyzer1','Spectrum Analyzer2'}, set_param([m '/' s{1}],'OpenAtSimulationStart','on'); end
    save_system(m);
end
end

function shot(m,stopt,titles,files)
set_param(m,'StopTime',num2str(stopt));
set_param(m,'SimulationCommand','start');
while ~strcmp(get_param(m,'SimulationStatus'),'stopped'), pause(0.5); end
pause(2);
ws=matlab.internal.webwindowmanager.instance.findAllWebwindows;
for k=1:numel(titles)
    for i=1:numel(ws)
        if isvalid(ws(i)) && strcmp(ws(i).Title,titles{k})
            try, imwrite(ws(i).getScreenshot, files{k}); catch e, disp(e.message); end
        end
    end
end
end
