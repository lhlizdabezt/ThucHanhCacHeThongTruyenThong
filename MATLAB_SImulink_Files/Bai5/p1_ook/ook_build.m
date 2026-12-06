function ook_build(mdl, part2, roll, rxdelay)
% Tao mo hinh OOK (Hinh 5.5: part2=false) hoac OOK + Raised Cosine (Hinh 5.6: part2=true)
% ook_build('ook_part1', false, 1, 0)
% ook_build('ook_part2', true, 1, 0)
warning off all
if nargin < 4, rxdelay = 0; end
here = fileparts(mfilename('fullpath'));
if bdIsLoaded(mdl), close_system(mdl, 0); end
new_system(mdl);
load_system('commrandsrc3'); load_system('commfilt2'); load_system('commsink2');
load_system('commutil2'); load_system('dspsnks4'); load_system('dsparch4');

set_param(mdl, 'SolverType', 'Fixed-step', 'Solver', 'FixedStepDiscrete', ...
    'FixedStep', '1/100000', 'StopTime', '10');

X = 0; if part2, X = 110; end   % do rong them cho 2 khoi Raised Cosine

% ---------------- Nguon du lieu ----------------
add_block('commrandsrc3/Bernoulli Binary Generator', [mdl '/Bernoulli Binary Generator'], ...
    'Position', [30 300 110 350], 'ProbabilityOfZero', '0.5', 'SeedSource', 'Auto', ...
    'SampleTime', '1/1000', 'OutputDataType', 'double');

% ---------------- Dieu che ----------------
txname = 'Bernoulli Binary Generator';
if part2
    add_block('commfilt2/Raised Cosine Transmit Filter', [mdl '/Raised Cosine Transmit Filter'], ...
        'Position', [150 295 240 355], 'filtType', 'Square root', 'R', num2str(roll), 'filtSpan', '10', ...
        'N', '10', 'filterGain', '1', 'InputProcessing', 'Columns as channels (frame based)', ...
        'RateOptions', 'Allow multirate processing');
    modsrc = 'Raised Cosine Transmit Filter';
else
    modsrc = 'Bernoulli Binary Generator';
end
add_block('simulink/Sources/Sine Wave', [mdl '/Sine Wave1'], 'Position', [190+X 390 230+X 420], ...
    'Amplitude', '1', 'Frequency', '2*pi*10000', 'Phase', '0', 'SampleTime', '1/100000', ...
    'SineType', 'Time based', 'TimeSource', 'Use simulation time');
add_block('simulink/Math Operations/Product', [mdl '/Product'], 'Position', [260+X 300 290+X 340], 'Inputs', '2');

% ---------------- Giai dieu che ----------------
add_block('simulink/Sources/Sine Wave', [mdl '/Sine Wave2'], 'Position', [380+X 390 420+X 420], ...
    'Amplitude', '1', 'Frequency', '2*pi*10000', 'Phase', '0', 'SampleTime', '1/100000', ...
    'SineType', 'Time based', 'TimeSource', 'Use simulation time');
add_block('simulink/Math Operations/Product', [mdl '/Product2'], 'Position', [450+X 300 480+X 340], 'Inputs', '2');

add_block('dsparch4/Digital Filter Design', [mdl '/Digital Filter Design'], 'Position', [540+X 290 640+X 350]);
design_lpf([mdl '/Digital Filter Design']);

if part2
    add_block('commfilt2/Raised Cosine Receive Filter', [mdl '/Raised Cosine Receive Filter'], ...
        'Position', [700+X 295 790+X 355], 'filtType', 'Square root', 'R', num2str(roll), 'filtSpan', '10', ...
        'N', '10', 'downFactor', '10', 'downOffset', '3', 'filterGain', '1', ...
        'InputProcessing', 'Columns as channels (frame based)', 'RateOptions', 'Allow multirate processing');
    X2 = 150;
else
    X2 = 0;
end
add_block('simulink/Discontinuities/Relay', [mdl '/Relay'], 'Position', [700+X+X2 305 740+X+X2 345], ...
    'OnSwitchValue', '0.3', 'OnOutputValue', '1', 'OffSwitchValue', '0.2', 'OffOutputValue', '0', ...
    'SampleTime', '1/1000');
add_block('simulink/Discrete/Zero-Order Hold', [mdl '/Zero-Order Hold'], ...
    'Position', [780+X+X2 305 820+X+X2 345], 'SampleTime', '1/1000');

add_block('commsink2/Error Rate Calculation', [mdl '/Error Rate Calculation'], ...
    'Position', [930+X+X2 290 1030+X+X2 350], 'PMode', 'Port', 'st_delay', '0', 'N', num2str(rxdelay));
add_block('simulink/Sinks/Display', [mdl '/Display1'], 'Position', [1090+X+X2 290 1170+X+X2 350]);
add_block('commutil2/Find Delay', [mdl '/Find Delay'], 'Position', [930+X+X2 410 1030+X+X2 470]);
add_block('simulink/Sinks/Display', [mdl '/Display2'], 'Position', [1090+X+X2 410 1170+X+X2 450]);

% ---------------- Thiet bi do ----------------
add_block('simulink/Sinks/Scope', [mdl '/Scope1'], 'Position', [330+X 90 370+X 150], 'NumInputPorts', '3');
add_block('simulink/Sinks/Scope', [mdl '/Scope2'], 'Position', [930+X+X2 90 990+X+X2 220], 'NumInputPorts', '6');
sa1 = [mdl '/Spectrum Analyzer1']; sa2 = [mdl '/Spectrum Analyzer2'];
add_block('dspsnks4/Spectrum Analyzer', sa1, 'Position', [150 480 200 530]);
add_block('dspsnks4/Spectrum Analyzer', sa2, 'Position', [330+X 480 380+X 530]);
if part2
    set_param(sa1, 'SampleRateSource', 'Property', 'SampleRate', '10000');
else
    set_param(sa1, 'SampleRateSource', 'Property', 'SampleRate', '1000');
end
set_param(sa2, 'SampleRateSource', 'Property', 'SampleRate', '100000');
for s = {sa1, sa2}
    set_param(s{1}, 'OpenAtSimulationStart', 'off');
end

% ---------------- Noi day ----------------
L = @(a, pa, b, pb) add_line(mdl, [a '/' num2str(pa)], [b '/' num2str(pb)], 'autorouting', 'smart');
bg = 'Bernoulli Binary Generator';
if part2
    L(bg, 1, 'Raised Cosine Transmit Filter', 1);
end
L(modsrc, 1, 'Product', 1);  L('Sine Wave1', 1, 'Product', 2);
L('Product', 1, 'Product2', 1); L('Sine Wave2', 1, 'Product2', 2);
L('Product2', 1, 'Digital Filter Design', 1);
if part2
    L('Digital Filter Design', 1, 'Raised Cosine Receive Filter', 1);
    L('Raised Cosine Receive Filter', 1, 'Relay', 1);
    filt_out = 'Raised Cosine Receive Filter';
else
    L('Digital Filter Design', 1, 'Relay', 1);
    filt_out = 'Digital Filter Design';
end
L('Relay', 1, 'Zero-Order Hold', 1);
L('Zero-Order Hold', 1, 'Error Rate Calculation', 2);
L(bg, 1, 'Error Rate Calculation', 1);
L('Error Rate Calculation', 1, 'Display1', 1);
L(bg, 1, 'Find Delay', 1); L('Zero-Order Hold', 1, 'Find Delay', 2);
L('Find Delay', 1, 'Display2', 1);
% Scope1: du lieu, song mang, tin hieu dieu che
L(bg, 1, 'Scope1', 1); L('Sine Wave1', 1, 'Scope1', 2); L('Product', 1, 'Scope1', 3);
% Scope2: du lieu, dieu che, sau nhan song mang, sau loc, sau Relay, sau ZOH
L(bg, 1, 'Scope2', 1); L('Product', 1, 'Scope2', 2); L('Product2', 1, 'Scope2', 3);
L(filt_out, 1, 'Scope2', 4); L('Relay', 1, 'Scope2', 5); L('Zero-Order Hold', 1, 'Scope2', 6);
% Spectrum Analyzer
L(modsrc, 1, 'Spectrum Analyzer1', 1);
L('Product', 1, 'Spectrum Analyzer2', 1);

% Nhan tin hieu cho de doc
nm = {'Bernoulli Binary Generator','Sine Wave1','Sine Wave2','Product','Product2'};
set_param([mdl '/Scope1'], 'LayoutDimensionsString', '[3, 1]');
set_param([mdl '/Scope2'], 'LayoutDimensionsString', '[6, 1]');
for b = find_system(mdl, 'SearchDepth', 1, 'Type', 'Block')', set_param(b{1}, 'ShowName', 'on'); end
save_system(mdl, fullfile(here, [mdl '.slx']));
end

function design_lpf(blk)
% Thiet ke bo loc thong thap (Digital Filter Design): Fs = 100 kHz, Fpass = 1.5 kHz, Fstop = 6 kHz (equiripple FIR)
Fs = 100000;
d = designfilt('lowpassfir', 'PassbandFrequency', 1500, 'StopbandFrequency', 6000, ...
    'PassbandRipple', 1, 'StopbandAttenuation', 50, 'SampleRate', Fs, 'DesignMethod', 'equiripple');
b = d.Coefficients;
Hd = dfilt.dffir(b);
ud = get_param(blk, 'UserData');
ud.current_filt = Hd;
ud.currentFs = Fs;
ud.currentName = 'Lowpass Equiripple';
set_param(blk, 'UserData', ud);
err = dspblkfdatool('InitFcn', blk);
if ~isempty(err), rethrow(err); end
end
