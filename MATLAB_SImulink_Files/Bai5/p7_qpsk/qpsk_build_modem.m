% Tao mo hinh Hinh 5.11: Dieu che & giai dieu che QPSK
function qpsk_build_modem(delayRx)
if nargin<1, delayRx = 2; end
m = 'qpsk_modem';
if bdIsLoaded(m), close_system(m,0); end
new_system(m); open_system(m);
load_system({'commrandsrc3','commdigbbndpm3','commfilt2','commsink2','commutil2','dspbuff3'});
set_param(m,'Solver','FixedStepDiscrete','FixedStep','1/100000','StopTime','0.01');

    function h = ab(src, name, pos, varargin)
        h = [m '/' name];
        add_block(src, h, 'Position', pos, varargin{:});
    end
sine = 'simulink/Sources/Sine Wave';
prod = 'simulink/Math Operations/Product';
c2ri = 'simulink/Math Operations/Complex to Real-Imag';

% ---- Phat ----
ab('commrandsrc3/Bernoulli Binary Generator','Bernoulli Binary Generator',[30 290 110 340], ...
    'ProbabilityOfZero','0.5','SeedSource','Auto','SampleTime','1/2000','SamplesPerFrame','2');
ab('commdigbbndpm3/QPSK Modulator Baseband','QPSK Modulator Baseband',[170 285 250 345], ...
    'InType','Bit','Enc','Gray','Ph','pi/4');
ab(c2ri,'Complex to Real-Imag1',[330 180 380 220],'Output','Real and imag');
ab(c2ri,'Complex to Real-Imag2',[330 295 380 335],'Output','Real and imag');
ab(sine,'Sine Wave1',[330 380 380 420],'Amplitude','1','Frequency','2*pi*10000','Phase','0','SampleTime','1/100000');
ab(sine,'Sine Wave2',[330 470 380 510],'Amplitude','1','Frequency','2*pi*10000','Phase','pi/2','SampleTime','1/100000');
ab(prod,'Product2',[450 290 480 330]);
ab(prod,'Product3',[450 420 480 460]);
ab('simulink/Math Operations/Add','Add',[540 355 570 395],'Inputs','++');

% ---- Thu ----
ab(sine,'Sine Wave3',[640 300 690 340],'Amplitude','1','Frequency','2*pi*10000','Phase','0','SampleTime','1/100000');
ab(sine,'Sine Wave4',[640 470 690 510],'Amplitude','1','Frequency','2*pi*10000','Phase','pi/2','SampleTime','1/100000');
ab(prod,'Product4',[740 290 770 330]);
ab(prod,'Product5',[740 420 770 460]);
ab('commfilt2/Integrate and Dump','Integrate and Dump1',[830 285 910 335],'obssamples','100','offsetsamples','0');
ab('commfilt2/Integrate and Dump','Integrate and Dump2',[830 415 910 465],'obssamples','100','offsetsamples','0');
ab('simulink/Math Operations/Real-Imag to Complex','Real-Imag to Complex',[970 345 1020 385],'Input','Real and imag');
ab('commdigbbndpm3/QPSK Demodulator Baseband','QPSK Demodulator Baseband',[1080 335 1160 395], ...
    'OutType','Bit','DecType','Hard decision','Dec','Gray','Ph','pi/4');

% ---- Do luong ----
ab('dspbuff3/Unbuffer','Unbuffer1',[1260 125 1310 155]);
ab('dspbuff3/Unbuffer','Unbuffer2',[1260 195 1310 225]);
ab('commsink2/Error Rate Calculation','Error Rate Calculation',[1260 290 1350 350], ...
    'N',num2str(delayRx),'PMode','Port');
ab('simulink/Sinks/Display','Display1',[1430 285 1520 355]);
ab('commutil2/Find Delay','Find Delay',[1260 400 1350 450]);
ab('simulink/Sinks/Display','Display2',[1430 405 1500 445]);
ab('simulink/Sinks/Scope','Scope1',[620 40 670 130],'NumInputPorts','4');
ab('simulink/Sinks/Scope','Scope2',[1400 120 1450 230],'NumInputPorts','2');

% ---- Day noi ----
function ln(a,b)
    add_line(m,a,b,'autorouting','smart');
end
ln('Bernoulli Binary Generator/1','QPSK Modulator Baseband/1');
ln('QPSK Modulator Baseband/1','Complex to Real-Imag1/1');
ln('QPSK Modulator Baseband/1','Complex to Real-Imag2/1');
ln('Complex to Real-Imag2/1','Product2/1');
ln('Sine Wave1/1','Product2/2');
ln('Complex to Real-Imag2/2','Product3/1');
ln('Sine Wave2/1','Product3/2');
ln('Product2/1','Add/1');
ln('Product3/1','Add/2');
ln('Add/1','Product4/1');
ln('Sine Wave3/1','Product4/2');
ln('Add/1','Product5/1');
ln('Sine Wave4/1','Product5/2');
ln('Product4/1','Integrate and Dump1/1');
ln('Product5/1','Integrate and Dump2/1');
ln('Integrate and Dump1/1','Real-Imag to Complex/1');
ln('Integrate and Dump2/1','Real-Imag to Complex/2');
ln('Real-Imag to Complex/1','QPSK Demodulator Baseband/1');
% Scope1: Bernoulli, Re, Im, Add
ln('Bernoulli Binary Generator/1','Scope1/1');
ln('Complex to Real-Imag1/1','Scope1/2');
ln('Complex to Real-Imag1/2','Scope1/3');
ln('Add/1','Scope1/4');
% Scope2 / Error / Delay
ln('Bernoulli Binary Generator/1','Unbuffer1/1');
ln('QPSK Demodulator Baseband/1','Unbuffer2/1');
ln('Unbuffer1/1','Scope2/1');
ln('Unbuffer2/1','Scope2/2');
ln('Bernoulli Binary Generator/1','Error Rate Calculation/1');
ln('QPSK Demodulator Baseband/1','Error Rate Calculation/2');
ln('Error Rate Calculation/1','Display1/1');
ln('Bernoulli Binary Generator/1','Find Delay/1');
ln('QPSK Demodulator Baseband/1','Find Delay/2');
ln('Find Delay/1','Display2/1');

set_param(m,'HideAutomaticNames','off');
bl=find_system(m,'SearchDepth',1,'Type','Block'); for i=1:numel(bl), set_param(bl{i},'ShowName','on'); end
% Scope cau hinh
for s = {'Scope1','Scope2'}
    set_param([m '/' s{1}],'OpenAtSimulationStart','off');
end
set_param([m '/Scope1'],'LayoutDimensionsString','[4,1]');
set_param([m '/Scope2'],'LayoutDimensionsString','[2,1]');
end
