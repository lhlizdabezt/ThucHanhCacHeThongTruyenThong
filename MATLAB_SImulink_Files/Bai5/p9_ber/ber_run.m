function ber_run()
% Do BER bang chinh mo hinh Simulink: sim() lap cho Eb/N0 = 0..10 dB (dung o 100 loi)
here = fileparts(mfilename('fullpath')); cd(here);
MAXBITS = '1e8';   % tran toi da (so bit) de han che thoi gian o Eb/N0 cao
res = struct();
for k = 1:2
    if k == 1, M = 'ber_bpsk'; else, M = 'ber_qpsk'; end
    load_system(fullfile(here, [M '.slx']));
    err = [M '/Error Rate Calculation'];
    set_param(err, 'maxBits', MAXBITS);
    set_param(M, 'StopTime', 'inf');
    ph = get_param(err, 'PortHandles');
    set_param(ph.Outport(1), 'DataLogging', 'on', 'DataLoggingNameMode', 'Custom', 'DataLoggingName', 'ber');
    set_param(M, 'SignalLogging', 'on', 'SignalLoggingName', 'logsout', 'SaveOutput', 'off');
    set_param([M '/Constellation Diagram1'], 'Commented', 'on');
    set_param([M '/Constellation Diagram2'], 'Commented', 'on');
    for mode = 1:2   % 1: Eb/N0 (bang de bai), 2: Es/N0 (cau hoi so sanh)
        if mode == 1
            set_param([M '/AWGN Channel'], 'NoiseMethod', 'Signal to noise ratio  (Eb/No)');
            L = 0:10;
        else
            set_param([M '/AWGN Channel'], 'NoiseMethod', 'Signal to noise ratio  (Es/No)');
            L = [5];
        end
        out = nan(numel(L), 4);
        for i = 1:numel(L)
            set_param([M '/AWGN Channel'], 'EbNo', num2str(L(i)), 'EsNo', num2str(L(i)));
            t0 = tic;
            so = sim(M);
            lg = so.logsout{1}.Values; d = lg.Data;
            d = squeeze(d); if size(d,1) == 3, last = d(:,end).'; else, last = d(end,:); end
            out(i,:) = [L(i) last(1:3)];
            fprintf('%s mode%d EbN0=%g: BER=%.4g err=%d bits=%.4g (%.1fs)\n', M, mode, L(i), last(1), last(2), last(3), toc(t0));
        end
        if mode == 1, res.(M).eb = out; else, res.(M).es = out; end
    end
    set_param(M, 'SignalLogging', 'off');
    close_system(M, 0);
end
save(fullfile(here, 'ber_results.mat'), 'res');
% bang CSV kem ly thuyet Q(sqrt(2Eb/N0))
f = fopen(fullfile(here, 'ber_table.csv'), 'w');
fprintf(f, 'EbN0_dB,BER_BPSK_sim,err_BPSK,bits_BPSK,BER_QPSK_sim,err_QPSK,bits_QPSK,BER_theory\n');
for i = 1:11
    e = 10^(i-1+0)/1; x = 10^((i-1)/10);
    th = 0.5*erfc(sqrt(x));
    b = res.ber_bpsk.eb(i,:); q = res.ber_qpsk.eb(i,:);
    fprintf(f, '%d,%.4g,%d,%.4g,%.4g,%d,%.4g,%.4g\n', i-1, b(2), b(3), b(4), q(2), q(3), q(4), th);
end
fclose(f);
end
