function ook_run(part, roll)
% Chay mo phong va chup anh tu cac block Simulink.
%   ook_run(1, 1)    : Phan 1 (Hinh 5.5)
%   ook_run(2, 1)    : Phan 2 (Hinh 5.6), roll-off 1
%   ook_run(2, 0.5)  : Phan 2, roll-off 0.5 (chi chup pho)
warning off all
here = fileparts(mfilename('fullpath'));
S = 1.5;                       % ti le DPI man hinh
if part == 1
    mdl = 'ook_part1'; rxd = 1; p2 = false; tag = 'p1';
else
    p2 = true; rxd = 6;
    if roll == 1, mdl = 'ook_part2'; tag = 'p2'; else, mdl = 'ook_part2_r05'; tag = 'p2r05'; end
end
ook_build(mdl, p2, roll, rxd);
load_system(mdl);
sa1 = [mdl '/Spectrum Analyzer1']; sa2 = [mdl '/Spectrum Analyzer2'];
sc1 = [mdl '/Scope1']; sc2 = [mdl '/Scope2'];

% ---------- Lan chay A: 10 s, Display + Spectrum Analyzer ----------
set_param(mdl, 'StopTime', '10');
set_param(sa1, 'OpenAtSimulationStart', 'on', 'WindowPosition', '[40 300 800 560]');
set_param(sa2, 'OpenAtSimulationStart', 'on', 'WindowPosition', '[860 300 800 560]');
set_param(sc1, 'OpenAtSimulationStart', 'off'); set_param(sc2, 'OpenAtSimulationStart', 'off');
sim(mdl); pause(1);
grab([40 300 800 560], S, fullfile(here, ['ook_' tag '_spectrum_analyzer1.png']));
grab([860 300 800 560], S, fullfile(here, ['ook_' tag '_spectrum_analyzer2.png']));
% Hien thi Display tren so do
open_system(mdl); set_param(mdl, 'ZoomFactor', 'FitSystem'); pause(2);
print(['-s' mdl], '-dpng', '-r200', fullfile(here, ['ook_' tag '_sodo_ketqua.png']));
set_param(sa1, 'OpenAtSimulationStart', 'off'); set_param(sa2, 'OpenAtSimulationStart', 'off');
save_system(mdl, fullfile(here, [mdl '.slx']));
close all hidden;

% ---------- Lan chay B: 0.03 s, Scope ----------
if roll ~= 1, return; end
set_param(mdl, 'StopTime', '0.03');
cfg1 = get_param(sc1, 'ScopeConfiguration');
cfg1.Position = [60 150 900 800]; cfg1.TimeSpan = 'Auto';
setax(cfg1, 1, [-0.2 1.2], 'Du lieu (Bernoulli)');
setax(cfg1, 2, [-1.5 1.5], 'Song mang (Sine Wave1)');
setax(cfg1, 3, [-1.5 1.5], 'Tin hieu sau dieu che (OOK)');
cfg2 = get_param(sc2, 'ScopeConfiguration');
cfg2.Position = [980 80 700 950]; cfg2.TimeSpan = 'Auto';
setax(cfg2, 1, [-0.2 1.2], 'Du lieu goc');
setax(cfg2, 2, [-1.5 1.5], 'Tin hieu dieu che');
setax(cfg2, 3, [-1.5 1.5], 'Sau Product2 (nhan song mang)');
setax(cfg2, 4, [-1 1], 'Sau bo loc thong thap');
setax(cfg2, 5, [-0.2 1.2], 'Sau Relay');
setax(cfg2, 6, [-0.2 1.2], 'Sau Zero-Order Hold (du lieu thu)');
set_param(sc1, 'OpenAtSimulationStart', 'on'); set_param(sc2, 'OpenAtSimulationStart', 'on');
sim(mdl); pause(3);
grab([60 150 900 800], S, fullfile(here, ['ook_' tag '_scope1.png']));
grab([980 80 700 950], S, fullfile(here, ['ook_' tag '_scope2.png']));
set_param(sc1, 'OpenAtSimulationStart', 'off'); set_param(sc2, 'OpenAtSimulationStart', 'off');
set_param(mdl, 'StopTime', '10');
save_system(mdl, fullfile(here, [mdl '.slx']));
end

function setax(cfg, k, yl, ttl)
cfg.ActiveDisplay = k; cfg.YLimits = yl; cfg.Title = ttl; cfg.ShowGrid = true;
end

function grab(pos, S, file)
% pos = [left bottom width height] theo toa do logic (goc duoi-trai); S = ti le DPI
sz = java.awt.Toolkit.getDefaultToolkit.getScreenSize;
H = sz.height;
x = round(pos(1) * S); w = round(pos(3) * S); h = round(pos(4) * S);
y = H - round((pos(2) + pos(4)) * S);
r = java.awt.Robot;
img = r.createScreenCapture(java.awt.Rectangle(x, y, w, h));
javax.imageio.ImageIO.write(img, 'png', java.io.File(file));
end
