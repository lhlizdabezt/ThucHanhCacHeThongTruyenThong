function bfsk_build_5_7()
% Tao mo hinh Hinh 5.7 - Dieu che & giai dieu che BFSK
m = 'bfsk_hinh5_7';
if bdIsLoaded(m), close_system(m,0); end
new_system(m); open_system(m);
load_system('commrandsrc3'); load_system('commsink2'); load_system('commutil2');
load_system('dspsnks4'); load_system('commfilt2');

set_param(m,'Solver','FixedStepDiscrete','FixedStep','1/100000','StopTime','0.1');

nl = newline;
add = @(src,name,pos) add_block(src,[m '/' name],'Position',pos);
BERN = ['commrandsrc3/Bernoulli Binary' nl 'Generator'];

% ---- nguon & dieu che ----
add(BERN,'Bernoulli Binary Generator',[40 150 120 190]);
set_param([m '/Bernoulli Binary Generator'],'ProbabilityOfZero','0.5','SeedSource','Auto','SampleTime','1/1000');
add('simulink/Sources/Constant','Constant',[40 310 80 340]); set_param([m '/Constant'],'Value','-1');
add('simulink/Math Operations/Sum','Add1',[200 295 230 335]); set_param([m '/Add1'],'Inputs','++','IconShape','rectangular');
add('simulink/Math Operations/Gain','Gain',[265 300 310 330]); set_param([m '/Gain'],'Gain','-1');
add('simulink/Sources/Sine Wave','Sine Wave1',[220 225 280 255]);
add('simulink/Sources/Sine Wave','Sine Wave2',[220 395 280 425]);
add('simulink/Math Operations/Product','Product1',[340 150 370 190]);
add('simulink/Math Operations/Product','Product2',[340 330 370 370]);
add('simulink/Math Operations/Sum','Add2',[460 245 490 285]); set_param([m '/Add2'],'Inputs','++','IconShape','rectangular');
set_param([m '/Sine Wave1'],'Amplitude','1','Frequency','2*pi*10000','SampleTime','1/100000');
set_param([m '/Sine Wave2'],'Amplitude','1','Frequency','2*pi*15000','SampleTime','1/100000');

% ---- giai dieu che ----
add('simulink/Math Operations/Product','Product3',[620 140 650 180]);
add('simulink/Math Operations/Product','Product4',[620 340 650 380]);
add('simulink/Sources/Sine Wave','Sine Wave3',[540 215 600 245]);
add('simulink/Sources/Sine Wave','Sine Wave4',[540 410 600 440]);
set_param([m '/Sine Wave3'],'Amplitude','1','Frequency','2*pi*10000','SampleTime','1/100000');
set_param([m '/Sine Wave4'],'Amplitude','1','Frequency','2*pi*15000','SampleTime','1/100000');
add(['commfilt2/Integrate' nl 'and Dump'],'Integrate and Dump1',[710 135 790 185]);
add(['commfilt2/Integrate' nl 'and Dump'],'Integrate and Dump2',[710 335 790 385]);
set_param([m '/Integrate and Dump1'],'obssamples','100');
set_param([m '/Integrate and Dump2'],'obssamples','100');
add('simulink/Math Operations/Sum','Add3',[880 245 910 285]); set_param([m '/Add3'],'Inputs','+-','IconShape','rectangular');
add('simulink/Discontinuities/Relay','Relay',[960 250 1000 280]);
set_param([m '/Relay'],'OnSwitchValue','1','OffSwitchValue','0','OnOutputValue','1','OffOutputValue','0','SampleTime','1/1000','ZeroCross','off');
add('simulink/Discrete/Zero-Order Hold','Zero-Order Hold',[1040 250 1080 280]);
set_param([m '/Zero-Order Hold'],'SampleTime','1/1000');

% ---- do loi ----
add(['commsink2/Error Rate' nl 'Calculation'],'Error Rate Calculation',[1200 190 1280 250]);
set_param([m '/Error Rate Calculation'],'PMode','Port','N','1');
add('dspsnks4/Display','Display1',[1340 195 1440 245]);
add(['commutil2/Find Delay'],'Find Delay',[1200 540 1280 590]);
add('dspsnks4/Display','Display2',[1340 550 1420 590]);

% ---- scope / spectrum ----
add('simulink/Sinks/Scope','Scope1',[440 20 480 110]);   set_param([m '/Scope1'],'NumInputPorts','4');
add('simulink/Sinks/Scope','Scope2',[960 440 1000 520]); set_param([m '/Scope2'],'NumInputPorts','3');
add('simulink/Sinks/Scope','Scope3',[1180 20 1220 100]); set_param([m '/Scope3'],'NumInputPorts','3');
add(['dspsnks4/Spectrum' nl 'Analyzer'],'Spectrum Analyzer1',[200 40 250 90]);
add(['dspsnks4/Spectrum' nl 'Analyzer'],'Spectrum Analyzer2',[540 480 590 530]);

% ---- noi day ----
ln(m,'Bernoulli Binary Generator',1,'Product1',1,164);
ln(m,'Sine Wave1',1,'Product1',2,310);
ln(m,'Bernoulli Binary Generator',1,'Add1',1,156);
ln(m,'Constant',1,'Add1',2,150);
ln(m,'Add1',1,'Gain',1);
ln(m,'Gain',1,'Product2',1,325);
ln(m,'Sine Wave2',1,'Product2',2,310);
ln(m,'Product1',1,'Add2',1,420);
ln(m,'Product2',1,'Add2',2,420);
ln(m,'Add2',1,'Product3',1,540);
ln(m,'Add2',1,'Product4',1,540);
ln(m,'Sine Wave3',1,'Product3',2,610);
ln(m,'Sine Wave4',1,'Product4',2,610);
ln(m,'Product3',1,'Integrate and Dump1',1);
ln(m,'Product4',1,'Integrate and Dump2',1);
ln(m,'Integrate and Dump1',1,'Add3',1,840);
ln(m,'Integrate and Dump2',1,'Add3',2,840);
ln(m,'Add3',1,'Relay',1);
ln(m,'Relay',1,'Zero-Order Hold',1);
ln(m,'Zero-Order Hold',1,'Error Rate Calculation',2,1120);
ln(m,'Bernoulli Binary Generator',1,'Error Rate Calculation',1,140);
ln(m,'Error Rate Calculation',1,'Display1',1);
ln(m,'Bernoulli Binary Generator',1,'Find Delay',1,148);
ln(m,'Zero-Order Hold',1,'Find Delay',2,1160);
ln(m,'Find Delay',1,'Display2',1);
% scope / spectrum
ln(m,'Bernoulli Binary Generator',1,'Spectrum Analyzer1',1,124);
ln(m,'Add2',1,'Spectrum Analyzer2',1,520);
ln(m,'Bernoulli Binary Generator',1,'Scope1',1,132);
ln(m,'Product1',1,'Scope1',2,400);
ln(m,'Product2',1,'Scope1',3,410);
ln(m,'Add2',1,'Scope1',4,430);
ln(m,'Integrate and Dump1',1,'Scope2',1,830);
ln(m,'Integrate and Dump2',1,'Scope2',2,840);
ln(m,'Add3',1,'Scope2',3,930);
ln(m,'Bernoulli Binary Generator',1,'Scope3',1,172);
ln(m,'Relay',1,'Scope3',2,1020);
ln(m,'Zero-Order Hold',1,'Scope3',3,1100);

% ---- nhan ----
set_param([m '/Sine Wave1'],'AttributesFormatString','Sine Wave (10 kHz)');
set_param([m '/Sine Wave2'],'AttributesFormatString','Sine Wave (15 kHz)');
set_param([m '/Sine Wave3'],'AttributesFormatString','Sine Wave (10 kHz)');
set_param([m '/Sine Wave4'],'AttributesFormatString','Sine Wave (15 kHz)');
set_param([m '/Integrate and Dump1'],'AttributesFormatString','100 mau');
set_param([m '/Integrate and Dump2'],'AttributesFormatString','100 mau');

% scope settings (tuy chinh khi chup)
for s = {'Scope1','Scope2','Scope3'}
    set_param([m '/' s{1}],'OpenAtSimulationStart','off');
end
bl=find_system(m,'SearchDepth',1,'Type','Block'); for i=1:numel(bl), set_param(bl{i},'ShowName','on'); end
for i=1:numel(bl), if isempty(get_param(bl{i},'AttributesFormatString')), set_param(bl{i},'AttributesFormatString',get_param(bl{i},'Name')); end, end
save_system(m, fullfile(fileparts(mfilename('fullpath')),[m '.slx']));
end

function ln(m,src,so,dst,di,midx)
    ps = get_param([m '/' src],'PortHandles'); pd = get_param([m '/' dst],'PortHandles');
    a = get_param(ps.Outport(so),'Position'); b = get_param(pd.Inport(di),'Position');
    if nargin<6 || isempty(midx), midx = (a(1)+b(1))/2; end
    if a(2)==b(2), pts=[a;b]; else, pts=[a; midx a(2); midx b(2); b]; end
    add_line(m,pts);
end
