% Tao mo hinh Hinh 5.12: Pho tin hieu QPSK, he so roll-off r
function qpsk_build_bw(r)
m = 'qpsk_bandwidth';
if bdIsLoaded(m), close_system(m,0); end
new_system(m); open_system(m);
load_system({'commrandsrc3','commdigbbndpm3','commfilt2','dspbuff3','dspsnks4'});
set_param(m,'Solver','FixedStepDiscrete','FixedStep','1/100000','StopTime','0.5', ...
    'HideAutomaticNames','off');
    function ab(src, name, pos, varargin)
        add_block(src, [m '/' name], 'Position', pos, varargin{:});
    end
    function ln(a,b)
        add_line(m,a,b,'autorouting','smart');
    end
sine = 'simulink/Sources/Sine Wave';
prod = 'simulink/Math Operations/Product';
c2ri = 'simulink/Math Operations/Complex to Real-Imag';
ab('commrandsrc3/Bernoulli Binary Generator','Bernoulli Binary Generator',[30 200 110 250], ...
    'ProbabilityOfZero','0.5','SeedSource','Auto','SampleTime','1/2000','SamplesPerFrame','2');
ab('commdigbbndpm3/QPSK Modulator Baseband','QPSK Modulator Baseband',[170 195 250 255], ...
    'InType','Bit','Enc','Gray','Ph','pi/4');
ab('commfilt2/Raised Cosine Transmit Filter','Raised Cosine Transmit Filter',[310 195 400 255], ...
    'filtType','Square root','R',num2str(r),'filtSpan','10','N','100','filterGain','1', ...
    'InputProcessing','Columns as channels (frame based)','RateOptions','Allow multirate processing');
ab('dspsnks4/Spectrum Analyzer','Spectrum Analyzer1',[470 60 520 110]);
ab(c2ri,'Complex to Real-Imag',[470 205 520 245]);
ab('dspbuff3/Unbuffer','Unbuffer1',[570 150 620 180]);
ab('dspbuff3/Unbuffer','Unbuffer2',[570 270 620 300]);
ab(sine,'Sine Wave1',[640 70 690 110],'Amplitude','1','Frequency','2*pi*10000','Phase','0','SampleTime','1/100000');
ab(sine,'Sine Wave2',[640 330 690 370],'Amplitude','1','Frequency','2*pi*10000','Phase','pi/2','SampleTime','1/100000');
ab(prod,'Product1',[760 140 790 180]);
ab(prod,'Product2',[760 270 790 310]);
ab('simulink/Math Operations/Add','Add',[860 195 890 235],'Inputs','++');
ab('dspsnks4/Spectrum Analyzer','Spectrum Analyzer2',[960 190 1010 240]);
ln('Bernoulli Binary Generator/1','QPSK Modulator Baseband/1');
ln('QPSK Modulator Baseband/1','Raised Cosine Transmit Filter/1');
ln('Raised Cosine Transmit Filter/1','Spectrum Analyzer1/1');
ln('Raised Cosine Transmit Filter/1','Complex to Real-Imag/1');
ln('Complex to Real-Imag/1','Unbuffer1/1');
ln('Complex to Real-Imag/2','Unbuffer2/1');
ln('Unbuffer1/1','Product1/1');
ln('Sine Wave1/1','Product1/2');
ln('Unbuffer2/1','Product2/1');
ln('Sine Wave2/1','Product2/2');
ln('Product1/1','Add/1');
ln('Product2/1','Add/2');
ln('Add/1','Spectrum Analyzer2/1');
bl = find_system(m,'SearchDepth',1,'Type','Block');
for i=1:numel(bl), set_param(bl{i},'ShowName','on'); end
% Spectrum Analyzer
set_param([m '/Spectrum Analyzer1'],'SampleRateSource','Inherited','PlotAsTwoSidedSpectrum','on', ...
    'FrequencySpan','Span and center frequency','Span','6000','CenterFrequency','0', ...
    'RBWSource','Property','RBW','20','OpenAtSimulationStart','off');
set_param([m '/Spectrum Analyzer2'],'SampleRateSource','Inherited', ...
    'FrequencySpan','Span and center frequency','Span','6000','CenterFrequency','10000', ...
    'RBWSource','Property','RBW','20','OpenAtSimulationStart','off');
end
