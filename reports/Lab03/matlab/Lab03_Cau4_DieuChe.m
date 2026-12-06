clc; clear; close all;

% Thời gian lấy mẫu và khoảng mô phỏng.
ts = 1/50000;
t = 0:ts:0.1;

% Tín hiệu thông tin và sóng mang.
Vm = 1; fm = 500;
mt = Vm*sin(2*pi*fm*t);
Vc = 1; fc = 5000;
omegac = 2*pi*fc;
xct = Vc*cos(omegac*t);
kf = 2000;

% Điều chế FM theo tích phân trong giáo trình.
yFM = zeros(1,length(t));
for i = 1:length(t)
    to = 0:ts:t(i);
    mtt = Vm*sin(2*pi*fm*to);
    if i == 1
        TP = 0;
    else
        TP = trapz(to,mtt);
    end
    yFM(i) = Vc*cos(omegac*t(i)+2*pi*kf*TP);
end

figure(1);
subplot(3,1,1);
plot(t,mt,'b-','LineWidth',1.6);
legend('m(t)'); xlabel('t (s)'); ylabel('V');
title('Tín hiệu thông tin'); grid on;
axis([0 0.01 -1.2 1.2]);


subplot(3,1,2);
plot(t,xct,'-','Color',[0 0.5 0],'LineWidth',1.6);
legend('x_c(t)'); xlabel('t (s)'); ylabel('V');
title('Sóng mang'); grid on;
axis([0 0.01 -1.2 1.2]);

subplot(3,1,3);
plot(t,yFM,'r-','LineWidth',1.6);
legend('y_{FM}(t)'); xlabel('t (s)'); ylabel('V');
title('Tín hiệu điều chế FM'); grid on;
axis([0 0.01 -1.2 1.2]);

% Quy cách chữ và kích thước hình trong báo cáo.
set(gcf,'Color','w','Units','centimeters', ...
    'Position',[2 2 16.5 18]);
ax = findall(gcf,'Type','axes');
set(ax,'Color','w','XColor','k','YColor','k', ...
    'GridColor',[0.7 0.7 0.7],'GridAlpha',0.4, ...
    'TitleFontSizeMultiplier',1,'LabelFontSizeMultiplier',1);
set(findall(gcf,'Type','text'),'Color','k');
set(findall(gcf,'Type','legend'),'Color','w','TextColor','k');
set(findall(gcf,'-property','FontName'), ...
    'FontName','Times New Roman');
set(findall(gcf,'-property','FontSize'),'FontSize',13);
