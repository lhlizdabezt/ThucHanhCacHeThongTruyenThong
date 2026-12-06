%% Bổ sung hình Scope từ dữ liệu mô phỏng của Lab 02
clear; close all; clc;
sourceDir = fileparts(mfilename('fullpath'));
root = fileparts(fileparts(fileparts(sourceDir)));
outdir = fullfile(root,'reports','Lab02','assets');
load(fullfile(outdir,'simulation_data.mat'),'signals','filters');
set(groot,'defaultFigureVisible','off','defaultAxesFontName','Times New Roman', ...
 'defaultTextFontName','Times New Roman','defaultAxesFontSize',13, ...
 'defaultTextFontSize',13,'defaultLegendFontSize',13, ...
 'defaultAxesTitleFontSizeMultiplier',1,'defaultAxesLabelFontSizeMultiplier',1, ...
 'defaultTextInterpreter','none','defaultLegendInterpreter','none');

a=signals.Bai2; idx=a.t>=.05 & a.t<.0525;
f=newfig(9); tiledlayout(3,1,'TileSpacing','compact','Padding','compact');
nexttile; draw(a.t(idx),a.m(idx)); title('Thông tin');
nexttile; draw(a.t(idx),5+a.m(idx)); title('Đầu ra Add');
nexttile; draw(a.t(idx),a.s(idx)); title('AM DSB-FC: phóng đại thời gian');
xlabel('Thời gian (ms)'); saveplot(f,outdir,'fc_scope_zoom');

idx=a.t>=.05 & a.t<.07;
f=newfig(7); tiledlayout(2,1,'TileSpacing','compact','Padding','compact');
nexttile; draw(a.t(idx),a.m(idx)); title('Thông tin ban đầu');
nexttile; draw(a.t(idx),a.z(idx)); title('Scope2: sau giải điều chế DSB-FC');
xlabel('Thời gian (ms)'); saveplot(f,outdir,'fc_scope2');

a=signals.FC_mu05; idx=a.t>=.05 & a.t<.0525;
f=newfig(7); draw(a.t(idx),a.s(idx)); hold on;
plot(a.t(idx)*1000,2*(5+a.m(idx)),'--','Color',[.8 .2 .1],'LineWidth',1);
plot(a.t(idx)*1000,-2*(5+a.m(idx)),'--','Color',[.8 .2 .1],'LineWidth',1);
ylim([-16 16]); xlabel('Thời gian (ms)');
title('AM với hệ số điều chế 0,5: phóng đại đường bao');
saveplot(f,outdir,'fc_mu05_zoom');

a=signals.Bai2_Suppressed_Carrier; idx=a.t>=.05 & a.t<.0504;
f=newfig(9); tiledlayout(3,1,'TileSpacing','compact','Padding','compact');
nexttile; draw(a.t(idx),a.m(idx)); title('Thông tin');
nexttile; draw(a.t(idx),sin(20000*pi*a.t(idx))); title('Sóng mang 10 kHz');
nexttile; draw(a.t(idx),a.s(idx)); title('DSB-SC: phóng đại 0,4 ms');
xlabel('Thời gian (ms)'); saveplot(f,outdir,'sc_scope_zoom');

idx=a.t>=.05 & a.t<.054;
f=newfig(7); draw(a.t(idx),a.m(idx)); hold on;
plot(a.t(idx)*1000,a.z(idx),'Color',[.8 .2 .1],'LineWidth',1);
xlabel('Thời gian (ms)'); title('Scope2 DSB-SC: cùng trục biên độ và thời gian');
legend('Thông tin ban đầu','Sau giải điều chế','Location','southoutside','Orientation','horizontal');
saveplot(f,outdir,'sc_scope2_overlay');

a=signals.Bai2_SSB; idx=a.t>=.05 & a.t<.054;
f=newfig(9); tiledlayout(3,1,'TileSpacing','compact','Padding','compact');
nexttile; draw(a.t(idx),a.m(idx)); title('Thông tin 1 kHz');
nexttile; draw(a.t(idx),sin(20000*pi*a.t(idx))); title('Sóng mang 10 kHz');
nexttile; draw(a.t(idx),a.s(idx)); title('Scope1 của mạch SSB: trước chọn biên');
xlabel('Thời gian (ms)'); saveplot(f,outdir,'ssb_scope1');

b=signals.SSB_LSB;
assert(max(abs(a.t-b.t))<1e-14);
f=newfig(7.5); draw(a.t(idx),a.m(idx)); hold on;
plot(a.t(idx)*1000,a.z(idx),'--','Color',[.45 .45 .45],'LineWidth',1);
plot(b.t(idx)*1000,b.z(idx),'Color',[.8 .2 .1],'LineWidth',1);
xlabel('Thời gian (ms)'); title('Scope2 SSB: đối chiếu hai cấu hình chọn biên');
legend('Thông tin','Chọn biên bậc 30; Fc = 9,1 kHz', ...
 'Chọn biên bậc 200; Fc = 10 kHz','Location','southoutside');
saveplot(f,outdir,'ssb_scope_compare');

a=signals.Bai2_AM_Co_Nhieu; n=a.r-a.s;
b=filters.Bai2_AM_Co_Nhieu.DigitalFilterDesign.b;
c=sin(10000*pi*a.t);
zclean=filter(b,1,a.s.*c); znoise=filter(b,1,n.*c);
assert(max(abs(a.z-zclean-znoise))<1e-10);
idx=a.t>=.05 & a.t<.07;
f=newfig(7); draw(a.t(idx),zclean(idx)); hold on;
plot(a.t(idx)*1000,a.z(idx),'Color',[.8 .2 .1],'LineWidth',1);
xlabel('Thời gian (ms)'); title('Scope2: đầu ra thu khi không nhiễu và có AWGN');
legend('Đầu ra thu không nhiễu','Đầu ra thu có AWGN','Location','southoutside','Orientation','horizontal');
saveplot(f,outdir,'noise_scope2_overlay');

f=newfig(7); tiledlayout(2,1,'TileSpacing','compact','Padding','compact');
nexttile; draw(a.t(idx),n(idx)); title('Nhiễu tại ngõ ra AWGN Channel');
nexttile; draw(a.t(idx),znoise(idx)); title('Thành phần nhiễu sau nhân thu và lọc');
xlabel('Thời gian (ms)'); saveplot(f,outdir,'noise_components');
fprintf('ADDITIONAL_SCOPE_QA=PASS; nine figures; noise decomposition checked.\n');

function f=newfig(height)
 f=figure('Color','w','Units','centimeters','Position',[2 2 16.5 height], ...
 'PaperUnits','centimeters','PaperPosition',[0 0 16.5 height],'PaperSize',[16.5 height]);
end
function draw(t,x)
 plot(t*1000,x,'Color',[0 .3 .7],'LineWidth',1); grid on; ylabel('V');
end
function saveplot(f,outdir,name)
 set(findall(f,'Type','axes'),'Color','w','XColor','k','YColor','k', ...
 'ZColor','k','GridColor',[.45 .45 .45]);
 set(findall(f,'Type','text'),'Color','k');
 set(findall(f,'Type','legend'),'Color','w','TextColor','k', ...
 'FontName','Times New Roman','FontSize',13,'EdgeColor',[.4 .4 .4]);
 print(f,fullfile(outdir,[name '.svg']),'-dsvg'); close(f);
end
