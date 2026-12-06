% Build Hinh 5.10 - Pho tin hieu BPSK (Lab 5, B.6) va chup Spectrum Analyzer
% Dung: bpsk_build_p6(rolloff)  -> tao bpsk_p6.slx; chay bpsk_capture_p6 de chup
function bpsk_build_p6(r)
if nargin<1, r = 1; end
mdl = 'bpsk_p6';
if bdIsLoaded(mdl), close_system(mdl,0); end
new_system(mdl); open_system(mdl);
L = @(s) sprintf(s);
add = @(src,name,pos) add_block(src,[mdl '/' name],'Position',pos);
ln  = @(a,b) add_line(mdl,a,b,'autorouting','smart');
load_system('commrandsrc3'); load_system('commdigbbndpm3'); load_system('commfilt2'); load_system('dspsrcs4'); load_system('dspsnks4');

add(L('commrandsrc3/Bernoulli Binary\nGenerator'),'Bernoulli Binary Generator',[30 125 100 165]);
set_param([mdl '/Bernoulli Binary Generator'],'ProbabilityOfZero','0.5','SeedSource','Auto','SampleTime','1/1000');
add(L('commdigbbndpm3/BPSK\nModulator\nBaseband'),'BPSK Modulator Baseband',[150 120 230 170]);
set_param([mdl '/BPSK Modulator Baseband'],'Ph','0');
add(L('commfilt2/Raised Cosine\nTransmit Filter'),'Raised Cosine Transmit Filter',[280 120 370 170]);
set_param([mdl '/Raised Cosine Transmit Filter'],'filtType','Square root','R',num2str(r), ...
    'filtSpan','10','N','10','filterGain','1','InputProcessing','Columns as channels (frame based)', ...
    'RateOptions','Allow multirate processing');
add('simulink/Math Operations/Complex to Real-Imag','Complex to Real-Imag',[420 130 470 160]);
set_param([mdl '/Complex to Real-Imag'],'Output','Real');
add('simulink/Math Operations/Product','Product',[540 135 570 165]);
add('dspsrcs4/Sine Wave','Sine Wave1',[470 220 520 250]);
set_param([mdl '/Sine Wave1'],'Amplitude','1','Frequency','10000','Phase','0','SampleMode','Discrete', ...
    'SampleTime','1/100000','SamplesPerFrame','1');
add('dspsnks4/Spectrum Analyzer','Spectrum Analyzer1',[620 50 660 100]);
add('dspsnks4/Spectrum Analyzer','Spectrum Analyzer2',[620 125 660 175]);
ln('Bernoulli Binary Generator/1','BPSK Modulator Baseband/1');
ln('BPSK Modulator Baseband/1','Raised Cosine Transmit Filter/1');
ln('Raised Cosine Transmit Filter/1','Complex to Real-Imag/1');
ln('Complex to Real-Imag/1','Product/1');
ln('Sine Wave1/1','Product/2');
ln('Complex to Real-Imag/1','Spectrum Analyzer1/1');
ln('Product/1','Spectrum Analyzer2/1');
set_param(mdl,'Solver','FixedStepDiscrete','SolverType','Fixed-step','FixedStep','1/100000', ...
    'StopTime','20','EnableMultiTasking','off');
save_system(mdl,fullfile(fileparts(mfilename('fullpath')),[mdl '.slx']));
end
