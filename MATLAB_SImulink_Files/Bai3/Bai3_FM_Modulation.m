clc; clear; close all;

% ============================================
% BAI 3 - DIEU CHE FM
% CAU 4 - PHAN 1
% ============================================

% ======== Thoi gian lay mau ========
ts = 1/50000;
t = 0:ts:0.1;

% ======== Tin hieu thong tin ========
Vm = 1;
fm = 500;
mt = Vm*sin(2*pi*fm*t);

% ======== Song mang ========
Vc = 1;
fc = 5000;
omegac = 2*pi*fc;
xct = Vc*cos(omegac*t);

% ======== Do nhay tan so ========
kf = 2000;

% ======== DIEU CHE FM ========
yFM = zeros(1,length(t));

for i = 1:length(t)

    to = 0:ts:t(i);
    mtt = Vm*sin(2*pi*fm*to);

    % Khac phuc loi trapz tai i = 1
    if i == 1
        TP = 0;
    else
        TP = 2*pi*kf*trapz(to,mtt);
    end

    yFM(i) = Vc*cos(omegac*t(i)+TP);

end

% ======== DO THI ========
figure(1);

% Tin hieu thong tin
subplot(3,1,1);
plot(t,mt,'b-','LineWidth',1.6);
hold on;
legend('m(t)');
xlabel('t (s)');
ylabel('V');
title('Tin hieu thong tin m(t)');
axis([0 0.01 -1.2 1.2]);
grid on;

% Tin hieu song mang
subplot(3,1,2);
plot(t,xct,'g-','LineWidth',1.6);
hold on;
legend('x_c(t)');
xlabel('t (s)');
ylabel('V');
title('Tin hieu song mang x_c(t)');
axis([0 0.01 -1.2 1.2]);
grid on;

% Tin hieu dieu che FM
subplot(3,1,3);
plot(t,yFM,'r-','LineWidth',1.6);
hold on;
legend('y_{FM}(t)');
xlabel('t (s)');
ylabel('V');
title('Tin hieu dieu che FM y_{FM}(t)');
axis([0 0.01 -1.2 1.2]);
grid on;

sgtitle('BAI 3 - DIEU CHE TAN SO FM');
