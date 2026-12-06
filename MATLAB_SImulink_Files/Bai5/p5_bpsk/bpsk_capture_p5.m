% Chay mo phong Hinh 5.9 va chup Scope1, Scope2, Display tu Simulink
function bpsk_capture_p5()
here = fileparts(mfilename('fullpath'));
bpsk_build_p5(1); m = 'bpsk_p5';
print(['-s' m],'-dpng','-r200',fullfile(here,'bpsk_p5_diagram.png'));

% ---- Scope1 ----
sc = get_param([m '/Scope1'],'ScopeConfiguration');
sc.Position=[100 100 800 520]; sc.TimeSpan='0.006'; sc.LayoutDimensions=[3 1];
t1 = {'Du lieu BPSK (Re) - tin hieu dai goc','Song mang Sine Wave1 (10 kHz)','Tin hieu BPSK sau Product1'};
for k=1:3, sc.ActiveDisplay=k; sc.YLimits=[-1.5 1.5]; sc.Title=t1{k}; end
sc.OpenAtSimulationStart=true;
set_param(m,'StopTime','0.018'); sim(m); pause(2);
shoot(sc.Position, fullfile(here,'bpsk_p5_scope1.png'));
sc.OpenAtSimulationStart=false; sc.Visible=false; pause(1);

% ---- Scope2 ----
sc = get_param([m '/Scope2'],'ScopeConfiguration');
sc.Position=[100 100 800 680]; sc.TimeSpan='0.01'; sc.LayoutDimensions=[4 1];
t2 = {'Bit vao (Bernoulli)','Sau Product2 (truoc Integrate and Dump)','Sau Integrate and Dump','Bit ra (BPSK Demodulator)'};
yl = {[-0.5 1.5],[-1.5 1.5],[-60 60],[-0.5 1.5]};
for k=1:4, sc.ActiveDisplay=k; sc.YLimits=yl{k}; sc.Title=t2{k}; end
sc.OpenAtSimulationStart=true;
set_param(m,'StopTime','0.02'); sim(m); pause(2);
shoot(sc.Position, fullfile(here,'bpsk_p5_scope2.png'));
sc.OpenAtSimulationStart=false; sc.Visible=false; pause(1);

% ---- Display (10 s = 10000 bit) ----
set_param(m,'StopTime','10'); sim(m);
print(['-s' m],'-dpng','-r200',fullfile(here,'bpsk_p5_display.png'));
save_system(m,fullfile(here,[m '.slx']));
end

function shoot(P, file)
s = 1.5; sz = java.awt.Toolkit.getDefaultToolkit.getScreenSize;
x0 = round(P(1)*s); x1 = round(P(3)*s)+2;
bot = round((1067-P(2))*s); h = round(P(4)*s)+44;
rect = java.awt.Rectangle(x0, bot-h, x1, h);
r = java.awt.Robot; img = r.createScreenCapture(rect);
w = rect.width; hh = rect.height; px = img.getRGB(0,0,w,hh,[],0,w);
px = typecast(int32(px),'uint32');
R = reshape(bitshift(bitand(px,uint32(16711680)),-16),w,hh)';
G = reshape(bitshift(bitand(px,uint32(65280)),-8),w,hh)';
B = reshape(bitand(px,uint32(255)),w,hh)';
imwrite(cat(3,uint8(R),uint8(G),uint8(B)),file);
end
