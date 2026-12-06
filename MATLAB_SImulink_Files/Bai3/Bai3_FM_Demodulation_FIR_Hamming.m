clc; clear; close all;

% ==============================================================
% BAI 3 - DIEU CHE VA GIAI DIEU CHE FM
% PHAN 2 - CAU 4
% Ket qua: 4 do thi, nen trang, nhan truc ro, xuat PNG 300 DPI
% ==============================================================

% 1. THOI GIAN LAY MAU
Ts = 1/50000;
Fs = 1/Ts;
t = 0:Ts:0.1;

% 2. TIN HIEU THONG TIN
Vm = 1;
fm = 500;
mt = Vm*sin(2*pi*fm*t);

% 3. SONG MANG
Vc = 1;
fc = 5000;
omegac = 2*pi*fc;
xct = Vc*cos(omegac*t);

% 4. DIEU CHE FM (kf = 2000 THEO MAU CODE GIAO TRINH)
kf = 2000;
TP = 2*pi*kf*cumtrapz(t,mt);   % Khong loi trapz tai t = 0
yFM = Vc*cos(omegac*t + TP);

% 5. GIAI DIEU CHE: DAO HAM -> BINH PHUONG -> LOC THONG THAP
yFM_dh = gradient(yFM,Ts);
yFM_bp = yFM_dh.^2;

% FIR Lowpass - Window Hamming bac 330, fcut = 750 Hz
% FIR: b chua 331 he so; a = 1 (khong co hoi tiep).
filterOrder = 330;
fcut = 750;
Wn = fcut/(Fs/2);
b = fir1(filterOrder,Wn,'low',hamming(filterOrder+1));
a = 1;
mDem = filter(b,a,yFM_bp);

% 6. LOAI THANH PHAN DC VA CHUAN HOA BIEN DO
% Chi dung vung on dinh de uoc luong DC va bien do.
steady = t >= 0.05;
mDem = mDem - mean(mDem(steady));
A = max(abs(mDem(steady)));
if ~isfinite(A) || A <= eps
    error('Khong the chuan hoa: bien do tin hieu giai dieu che khong hop le.');
end
mDem = mDem/A;

% 7. IN THONG SO KIEM TRA
fprintf('\n========== BAI 3 - FM ==========\n');
fprintf('Fs = %.0f Hz, Ts = %.8g s\n',Fs,Ts);
fprintf('Vm = %.1f V, fm = %.0f Hz\n',Vm,fm);
fprintf('Vc = %.1f V, fc = %.0f Hz\n',Vc,fc);
fprintf('kf = %.0f Hz/V (theo code giao trinh)\n',kf);
fprintf('FIR Hamming bac %d, fcut = %.0f Hz\n',filterOrder,fcut);
fprintf('Bien do demod vung on dinh = %.4f V\n',max(abs(mDem(steady))));

% 8. VE DU 4 DO THI THEO GIAO TRINH (MAU NEN TRANG)
startp = 4500;
endp = 5000;
idx = startp:endp;

fig = figure(1);
set(fig,'Color','w','Position',[100 70 1150 880]);

signals = {mt, xct, yFM, mDem};
colors = {[0.00 0.25 0.85], [0.00 0.55 0.20], ...
          [0.85 0.15 0.10], [0.00 0.65 0.75]};
legends = {'m(t)','x_c(t)','y_{FM}(t)','m_{de}(t)'};
headings = {'Tin hieu thong tin m(t)', ...
            'Tin hieu song mang x_c(t)', ...
            'Tin hieu dieu che FM y_{FM}(t)', ...
            'Tin hieu giai dieu che m_{de}(t)'};

for j = 1:4
    ax = subplot(4,1,j);
    plot(ax,t(idx),signals{j}(idx),'-', ...
         'Color',colors{j},'LineWidth',1.5);
    set(ax,'Color','w','XColor','k','YColor','k', ...
        'GridColor',[0.7 0.7 0.7], 'GridAlpha',0.30, ...
        'FontName','Arial','FontSize',10,'LineWidth',0.8);
    ylim(ax,[-1.2 1.2]);
    xlim(ax,[t(idx(1)) t(idx(end))]);
    grid(ax,'on');
    title(ax,headings{j},'Color','k','FontSize',11);
    xlabel(ax,'t (s)','Color','k');
    ylabel(ax,'V','Color','k');
    lgd = legend(ax,legends{j},'Location','northeast');
    set(lgd,'Color','w','TextColor','k','EdgeColor',[0.65 0.65 0.65]);
end

sgtitle(fig,'BAI 3 - DIEU CHE VA GIAI DIEU CHE FM', ...
        'Color','k','FontSize',15,'FontWeight','bold');

% 9. XUAT ANH PNG 300 DPI (THU MUC LAM VIEC MATLAB)
outputFile = fullfile(pwd,'Bai3_FM_Demodulation_FIR_Hamming.png');
exportgraphics(fig,outputFile,'Resolution',300,'BackgroundColor','white');
fprintf('Da luu do thi: %s\n',outputFile);
