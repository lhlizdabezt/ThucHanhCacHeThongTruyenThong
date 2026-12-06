cd(fileparts(mfilename('fullpath')));
m = 'qpsk_bandwidth';
pos = [60 150 900 560];
for r = [1 0.5]
    qpsk_build_bw(r);
    for k = 1:2
        set_param(sprintf('%s/Spectrum Analyzer%d',m,k),'WindowPosition',mat2str(pos),'OpenAtSimulationStart','on');
    end
    if r==1, save_system(m,'qpsk_bandwidth.slx'); end
    sim(m); pause(2);
    tag = strrep(num2str(r),'.','');
    for k = 1:2
        qpsk_shot(sprintf('%s/Spectrum Analyzer%d',m,k), sprintf('qpsk_pho%d_r%s.png',k,tag), pos);
    end
    if r==1
        for k = 1:2, set_param(sprintf('%s/Spectrum Analyzer%d',m,k),'OpenAtSimulationStart','off'); end
        print(['-s' m],'-dpng','-r200','qpsk_so_do_5_12.png');
        save_system(m,'qpsk_bandwidth.slx');
    end
end
