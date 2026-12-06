% Chay mo hinh Hinh 5.11, chup scope & so do
cd(fileparts(mfilename('fullpath')));
qpsk_build_modem(2);
m = 'qpsk_modem';
sc1 = [m '/Scope1']; sc2 = [m '/Scope2'];
pos1 = [60 120 900 640]; pos2 = [60 120 900 420];
set_param(m,'StopTime','0.01');
set_param(sc1,'OpenAtSimulationStart','on','TimeSpan','0.004','ShowLegend','off','ShowGrid','on');
set_param(sc2,'OpenAtSimulationStart','on','TimeSpan','0.01','ShowGrid','on');
t1 = {'Bit vao (Bernoulli, khung 2 bit)','I = Re{QPSK Mod}','Q = Im{QPSK Mod}','Tin hieu QPSK dai qua (Add)'};
for k=1:4
    try, set_param(sc1,'ActiveDisplayString',num2str(k),'Title',t1{k}); catch ME, disp(ME.message); end
end
t2 = {'Bit phat (Unbuffer1)','Bit thu (Unbuffer2)'};
for k=1:2
    try, set_param(sc2,'ActiveDisplayString',num2str(k),'Title',t2{k}); catch ME, disp(ME.message); end
end
c1 = get_param(sc1,'ScopeConfiguration'); c1.Position = pos1;
c2 = get_param(sc2,'ScopeConfiguration'); c2.Position = pos2;
save_system(m);
set_param(m,'StopTime','0.004'); sim(m); pause(2);
qpsk_shot(sc1,'qpsk_scope1.png',pos1);
set_param(m,'StopTime','0.01'); sim(m); pause(2);
qpsk_shot(sc2,'qpsk_scope2.png',pos2);
% chay 10 s de Display hien thi BER / delay
set_param(sc1,'OpenAtSimulationStart','off'); set_param(sc2,'OpenAtSimulationStart','off');
set_param(m,'StopTime','10');
sim(m);
print(['-s' m],'-dpng','-r200','qpsk_so_do_5_11.png');
set_param(m,'StopTime','0.01');
save_system(m);
