clc; clear; close all;

% Thông số theo câu 4 của giáo trình.
ts = 1/50000;
fs = 1/ts;
t = 0:ts:0.1;
Vm = 1; fm = 500;
mt = Vm*sin(2*pi*fm*t);
Vc = 1; fc = 5000;
omegac = 2*pi*fc;
xct = Vc*cos(omegac*t);
kf = 2000;

% Tính tín hiệu FM bằng tích phân hình thang.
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

% Đạo hàm số giữ nguyên số phần tử, rồi bình phương.
yFM_dh = gradient(yFM,ts);
yFM_bp = yFM_dh.^2;

% Hoàn thiện hai dòng lọc đúng cấu trúc đề.
fc = 750; % Từ đây fc là tần số cắt của bộ lọc.
[b,a] = butter(12,fc/(fs/2),'low');
mDem = filter(b,a,yFM_bp);

% Cùng bộ lọc Butterworth, dùng dạng SOS để chạy ổn định.
[z,p,k] = butter(12,fc/(fs/2),'low');
sos = zp2sos(z,p,k);
mDem = sosfilt(sos,yFM_bp);

% Loại DC và chuẩn hóa đúng hai dòng của giáo trình.
mDem = mDem - mean(mDem);
mDem = mDem./max(mDem);

startp = 4500;
endp = 5000;
idx = startp:endp;
figure(1);

subplot(4,1,1);
plot(t(idx),mt(idx),'b-','LineWidth',1.6);
legend('m(t)'); xlabel('t (s)'); ylabel('V');
title('Tín hiệu thông tin'); grid on;

subplot(4,1,2);
plot(t(idx),xct(idx),'-','Color',[0 0.5 0], ...
    'LineWidth',1.6);
legend('x_c(t)'); xlabel('t (s)'); ylabel('V');
title('Sóng mang'); grid on;

subplot(4,1,3);
plot(t(idx),yFM(idx),'r-','LineWidth',1.6);
legend('y_{FM}(t)'); xlabel('t (s)'); ylabel('V');
title('Tín hiệu điều chế FM'); grid on;

subplot(4,1,4);
plot(t(idx),mDem(idx),'-','Color',[0 0.45 0.55], ...
    'LineWidth',1.6);
legend('m_{de}(t)'); xlabel('t (s)'); ylabel('V');
title('Tín hiệu giải điều chế'); grid on;

% Quy cách chữ và kích thước hình trong báo cáo.
set(gcf,'Color','w','Units','centimeters', ...
    'Position',[2 2 16.5 20]);
ax = findall(gcf,'Type','axes');
set(ax,'YLim',[-1.2 1.2]);
set(ax,'Color','w','XColor','k','YColor','k', ...
    'GridColor',[0.7 0.7 0.7],'GridAlpha',0.4, ...
    'TitleFontSizeMultiplier',1,'LabelFontSizeMultiplier',1);
set(findall(gcf,'Type','text'),'Color','k');
set(findall(gcf,'Type','legend'),'Color','w','TextColor','k');
set(findall(gcf,'-property','FontName'), ...
    'FontName','Times New Roman');
set(findall(gcf,'-property','FontSize'),'FontSize',13);
