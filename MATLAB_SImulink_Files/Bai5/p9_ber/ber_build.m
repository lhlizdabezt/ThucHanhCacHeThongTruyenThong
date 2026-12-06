function ber_build()
% Tao 2 mo hinh Simulink: ber_bpsk (Hinh 5.13) va ber_qpsk (Hinh 5.14)
here = fileparts(mfilename('fullpath'));
load_system('commrandsrc3'); load_system('commgenrandsrc3'); load_system('commchan3'); load_system('commsink2');
load_system('commdigbbndpm3'); load_system('dspbuff3'); load_system('simulink');
for k = 1:2
    if k == 1, M = 'ber_bpsk'; bits = 1; else, M = 'ber_qpsk'; bits = 2; end
    if bdIsLoaded(M), close_system(M, 0); end
    new_system(M); open_system(M);
    set_param(M, 'Solver', 'FixedStepDiscrete', 'FixedStep', num2str(1/(1000*bits)), 'StopTime', 'inf');
    % --- khoi ---
    P = @(s) sprintf(s);
    bern = [M '/Bernoulli Binary Generator'];
    add_block('commrandsrc3/Bernoulli Binary Generator', bern, 'Position', [60 100 150 160]);
    set_param(bern, 'ProbabilityOfZero', '0.5', 'SeedSource', 'Auto', 'SamplesPerFrame', '200', 'OutputDataType', 'double');
    if k == 1, set_param(bern, 'SampleTime', '1/1000'); else, set_param(bern, 'SampleTime', '1/2000'); end
    if k == 1
        mod = [M '/BPSK Modulator Baseband']; demod = [M '/BPSK Demodulator Baseband'];
        add_block(P('commdigbbndpm3/BPSK\nModulator\nBaseband'), mod, 'Position', [210 95 290 165]);
        add_block(P('commdigbbndpm3/BPSK\nDemodulator\nBaseband'), demod, 'Position', [560 95 640 165]);
    else
        mod = [M '/QPSK Modulator Baseband']; demod = [M '/QPSK Demodulator Baseband'];
        add_block(P('commdigbbndpm3/QPSK\nModulator\nBaseband'), mod, 'Position', [210 95 290 165]);
        add_block(P('commdigbbndpm3/QPSK\nDemodulator\nBaseband'), demod, 'Position', [560 95 640 165]);
        set_param(mod, 'InType', 'Bit'); set_param(demod, 'OutType', 'Bit');
    end
    awgn = [M '/AWGN Channel'];
    add_block(P('commchan3/AWGN\nChannel'), awgn, 'Position', [380 95 470 165]);
    set_param(awgn, 'NoiseMethod', 'Signal to noise ratio  (Eb/No)');
    set_param(awgn, 'EbNo', '5', 'BitsPerSymbol', num2str(bits), 'SignalPower', '1', ...
        'SpecifySymbolPeriod', 'on', 'SymbolPeriod', '1/1000');
    set_param(bern,'SimulateUsing','Interpreted execution'); set_param(awgn,'SimulateUsing','Interpreted execution');
    fn = get_param(mod,'Name');
    err = [M '/Error Rate Calculation'];
    add_block(P('commsink2/Error Rate\nCalculation'), err, 'Position', [800 60 900 140]);
    set_param(err, 'PMode', 'Port', 'stop', 'on', 'numErr', '100', 'maxBits', 'inf', 'st_delay', '0');
    dsp = [M '/Display'];
    add_block('simulink/Sinks/Display', dsp, 'Position', [980 60 1080 140]);
    cd1 = [M '/Constellation Diagram1']; cd2 = [M '/Constellation Diagram2'];
    add_block('commsink2/Constellation Diagram', cd1, 'Position', [405 250 465 310]);
    add_block('commsink2/Constellation Diagram', cd2, 'Position', [585 250 645 310]);
    if k == 1
        add_line(M, 'Bernoulli Binary Generator/1', 'Error Rate Calculation/1', 'autorouting', 'on');
        add_line(M, 'Bernoulli Binary Generator/1', 'BPSK Modulator Baseband/1');
        add_line(M, 'BPSK Modulator Baseband/1', 'AWGN Channel/1');
        add_line(M, 'AWGN Channel/1', 'BPSK Demodulator Baseband/1');
        add_line(M, 'BPSK Demodulator Baseband/1', 'Error Rate Calculation/2', 'autorouting', 'on');
    else
        ub1 = [M '/Unbuffer1']; ub2 = [M '/Unbuffer2'];
        add_block('dspbuff3/Unbuffer', ub1, 'Position', [700 30 760 70]);
        add_block('dspbuff3/Unbuffer', ub2, 'Position', [700 130 760 170]);
        add_line(M, 'Bernoulli Binary Generator/1', 'Unbuffer1/1', 'autorouting', 'on');
        add_line(M, 'Bernoulli Binary Generator/1', 'QPSK Modulator Baseband/1');
        add_line(M, 'QPSK Modulator Baseband/1', 'AWGN Channel/1');
        add_line(M, 'AWGN Channel/1', 'QPSK Demodulator Baseband/1');
        add_line(M, 'QPSK Demodulator Baseband/1', 'Unbuffer2/1', 'autorouting', 'on');
        add_line(M, 'Unbuffer1/1', 'Error Rate Calculation/1', 'autorouting', 'on');
        add_line(M, 'Unbuffer2/1', 'Error Rate Calculation/2', 'autorouting', 'on');
    end
    add_line(M, 'Error Rate Calculation/1', 'Display/1', 'autorouting', 'on');
    add_line(M, [fn '/1'], 'Constellation Diagram1/1', 'autorouting', 'on');
    add_line(M, 'AWGN Channel/1', 'Constellation Diagram2/1', 'autorouting', 'on');
    for c = {cd1, cd2}
        sc = get_param(c{1}, 'ScopeConfiguration'); sc.OpenAtSimulationStart = false; sc.ShowGrid = true;
        if k == 1, sc.ReferenceConstellation = [1 -1]; end
        sc.AxesLimits = [-2 2];
    end
    save_system(M, fullfile(here, [M '.slx']));
end
end
