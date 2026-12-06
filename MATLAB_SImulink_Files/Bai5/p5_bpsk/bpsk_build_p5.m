% Build Hinh 5.9 - Dieu che & giai dieu che BPSK (Lab 5, B.5)
% Dung: bpsk_build_p5(delay)   (delay = ket qua Find Delay, mac dinh 1)
function bpsk_build_p5(rxdelay)
if nargin<1, rxdelay = 1; end
mdl = 'bpsk_p5';
if bdIsLoaded(mdl), close_system(mdl,0); end
new_system(mdl); open_system(mdl);
L = @(s) sprintf(s);
add = @(src,name,pos) add_block(src,[mdl '/' name],'Position',pos);
ln  = @(a,b) add_line(mdl,a,b,'autorouting','smart');

load_system('commrandsrc3'); load_system('commdigbbndpm3'); load_system('commfilt2');
load_system('commsink2'); load_system('commutil2'); load_system('dspsrcs4');

add(L('commrandsrc3/Bernoulli Binary\nGenerator'),'Bernoulli Binary Generator',[30 135 100 175]);
set_param([mdl '/Bernoulli Binary Generator'],'ProbabilityOfZero','0.5','SeedSource','Auto','SampleTime','1/1000');
add(L('commdigbbndpm3/BPSK\nModulator\nBaseband'),'BPSK Modulator Baseband',[150 130 230 180]);
set_param([mdl '/BPSK Modulator Baseband'],'Ph','0');
add('simulink/Math Operations/Complex to Real-Imag','Complex to Real-Imag2',[280 140 330 170]);
set_param([mdl '/Complex to Real-Imag2'],'Output','Real');
add('simulink/Math Operations/Complex to Real-Imag','Complex to Real-Imag1',[280 60 330 90]);
set_param([mdl '/Complex to Real-Imag1'],'Output','Real');

add('simulink/Math Operations/Product','Product1',[390 140 420 170]);
add('simulink/Math Operations/Product','Product2',[480 140 510 170]);
add('dspsrcs4/Sine Wave','Sine Wave1',[370 230 420 260]);
add('dspsrcs4/Sine Wave','Sine Wave2',[460 230 510 260]);
for s = {'Sine Wave1','Sine Wave2'}
    set_param([mdl '/' s{1}],'Amplitude','1','Frequency','10000','Phase','0', ...
        'SampleMode','Discrete','SampleTime','1/100000','SamplesPerFrame','1');
end
add(L('commfilt2/Integrate\nand Dump'),'Integrate and Dump',[560 135 630 175]);
set_param([mdl '/Integrate and Dump'],'obssamples','100','offsetsamples','0');
add('simulink/Math Operations/Real-Imag to Complex','Real-Imag to Complex',[670 140 720 170]);
set_param([mdl '/Real-Imag to Complex'],'Input','Real');
add(L('commdigbbndpm3/BPSK\nDemodulator\nBaseband'),'BPSK Demodulator Baseband',[760 130 840 180]);
set_param([mdl '/BPSK Demodulator Baseband'],'DecType','Hard decision','Ph','0');

add(L('commsink2/Error Rate\nCalculation'),'Error Rate Calculation',[900 110 990 170]);
set_param([mdl '/Error Rate Calculation'],'N',num2str(rxdelay),'PMode','Port');
add('simulink/Sinks/Display','Display1',[1050 100 1130 180]);
add('commutil2/Find Delay','Find Delay',[900 215 990 265]);
add('simulink/Sinks/Display','Display2',[1050 215 1130 265]);

add('simulink/Sinks/Scope','Scope1',[470 40 510 100]);
set_param([mdl '/Scope1'],'NumInputPorts','3');
add('simulink/Sinks/Scope','Scope2',[1050 20 1090 90]);
set_param([mdl '/Scope2'],'NumInputPorts','4');

% day noi
ln('Bernoulli Binary Generator/1','BPSK Modulator Baseband/1');
ln('BPSK Modulator Baseband/1','Complex to Real-Imag2/1');
ln('BPSK Modulator Baseband/1','Complex to Real-Imag1/1');
ln('Complex to Real-Imag2/1','Product1/1');
ln('Sine Wave1/1','Product1/2');
ln('Product1/1','Product2/1');
ln('Sine Wave2/1','Product2/2');
ln('Product2/1','Integrate and Dump/1');
ln('Integrate and Dump/1','Real-Imag to Complex/1');
ln('Real-Imag to Complex/1','BPSK Demodulator Baseband/1');
ln('Bernoulli Binary Generator/1','Error Rate Calculation/1');
ln('BPSK Demodulator Baseband/1','Error Rate Calculation/2');
ln('Error Rate Calculation/1','Display1/1');
ln('Bernoulli Binary Generator/1','Find Delay/1');
ln('BPSK Demodulator Baseband/1','Find Delay/2');
ln('Find Delay/1','Display2/1');
% Scope1: du lieu BPSK (Re), song mang, tin hieu da dieu che
ln('Complex to Real-Imag1/1','Scope1/1');
ln('Sine Wave1/1','Scope1/2');
ln('Product1/1','Scope1/3');
% Scope2: bit vao, sau Product2, sau Integrate&Dump, bit ra
ln('Bernoulli Binary Generator/1','Scope2/1');
ln('Product2/1','Scope2/2');
ln('Integrate and Dump/1','Scope2/3');
ln('BPSK Demodulator Baseband/1','Scope2/4');

set_param(mdl,'Solver','FixedStepDiscrete','FixedStep','1/100000','StopTime','0.02', ...
    'SolverType','Fixed-step','EnableMultiTasking','off');
save_system(mdl,fullfile(fileparts(mfilename('fullpath')),[mdl '.slx']));
end
