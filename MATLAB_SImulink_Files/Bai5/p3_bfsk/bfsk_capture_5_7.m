function bfsk_capture_5_7()
% Chay mo hinh Hinh 5.7 va chup anh tu cac block Scope / Spectrum Analyzer / Display
here = fileparts(mfilename('fullpath')); cd(here);
m = 'bfsk_hinh5_7'; load_system(fullfile(here,[m '.slx']));
nl = newline;
% ---- so do ----
open_system(m); pause(1);
print(['-s' m],'-dpng','-r200',fullfile(here,'bfsk_so_do_hinh5_7.png'));

for s={'Spectrum Analyzer1','Spectrum Analyzer2'}, set_param([m '/' s{1}],'OpenAtSimulationStart','off'); end
% ---- Scope1 (dieu che) ----
cfgScope(m,'Scope1',[4 1],0.01,{'Du lieu nhi phan (Bernoulli)','Product1: b(t)*sin(2*pi*10k*t)','Product2: (1-b(t))*sin(2*pi*15k*t)','Add2: tin hieu BFSK'},{[-0.5 1.5],[-1.5 1.5],[-1.5 1.5],[-1.5 1.5]});
run_and_shot(m,0.01,'Scope1',fullfile(here,'bfsk_scope1.png'));
% ---- Scope2 (giai dieu che) & Scope3 ----
cfgScope(m,'Scope2',[3 1],0.02,{'Integrate and Dump1 (nhanh 10 kHz)','Integrate and Dump2 (nhanh 15 kHz)','Add3 = ID1 - ID2'},{[-10 70],[-10 70],[-70 70]});
cfgScope(m,'Scope3',[3 1],0.02,{'Tx: du lieu goc','Relay (ngo ra quyet dinh)','Rx: Zero-Order Hold'},{[-0.5 1.5],[-0.5 1.5],[-0.5 1.5]});
set_param([m '/Scope1'],'OpenAtSimulationStart','off');
run_and_shot(m,0.02,{'Scope2','Scope3'},{fullfile(here,'bfsk_scope2.png'),fullfile(here,'bfsk_scope3.png')});
set_param([m '/Scope1'],'OpenAtSimulationStart','on');
% ---- Spectrum ----
cfgSA(m,'Spectrum Analyzer1',10);
cfgSA(m,'Spectrum Analyzer2',100);
for s={'Scope1','Scope2','Scope3'}, set_param([m '/' s{1}],'OpenAtSimulationStart','off'); end
run_and_shot(m,2,{'Spectrum Analyzer1','Spectrum Analyzer2'},{fullfile(here,'bfsk_spectrum1.png'),fullfile(here,'bfsk_spectrum2.png')});
for s={'Spectrum Analyzer1','Spectrum Analyzer2'}, set_param([m '/' s{1}],'OpenAtSimulationStart','off'); end
% ---- Display (error rate, delay) ----
set_param(m,'StopTime','1');
sim(m); pause(1);
print(['-s' m],'-dpng','-r200',fullfile(here,'bfsk_displays.png'));
set_param(m,'StopTime','0.1');
for s={'Scope1','Scope2','Scope3','Spectrum Analyzer1','Spectrum Analyzer2'}, set_param([m '/' s{1}],'OpenAtSimulationStart','on'); end
save_system(m);
end

function cfgScope(m,blk,lay,span,titles,ylims)
b=[m '/' blk]; set_param(b,'OpenAtSimulationStart','on');
sc=get_param(b,'ScopeConfiguration');
sc.LayoutDimensions=lay; sc.TimeSpan=num2str(span); sc.Position=[50 50 900 700];
for k=1:numel(titles)
    sc.ActiveDisplay=k; sc.Title=titles{k}; sc.YLimits=ylims{k}; sc.ShowGrid=true;
end
end

function cfgSA(m,blk,rbw)
b=[m '/' blk]; set_param(b,'OpenAtSimulationStart','on');
set_param(b,'PlotAsTwoSidedSpectrum','off','SpectrumUnits','dBW','RBWSource','Property','RBW',num2str(rbw));
end

function run_and_shot(m,stopt,titles,files)
if ischar(titles), titles={titles}; files={files}; end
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
