function ber_capture()
% Chay mo hinh voi Constellation Diagram mo, chup man hinh vung cua so scope o Eb/N0 = 5 va 10 dB
here = fileparts(mfilename('fullpath')); cd(here);
NET.addAssembly('System.Drawing'); NET.addAssembly('System.Windows.Forms');
for k = 1:2
    if k == 1, M = 'ber_bpsk'; else, M = 'ber_qpsk'; end
    for e = [5 10]
        bdclose all; load_system(fullfile(here, [M '.slx']));
        set_param([M '/Constellation Diagram1'], 'Commented', 'on');   % chi mo Constellation Diagram2 (sau kenh)
        set_param([M '/Constellation Diagram2'], 'Commented', 'off');
        sc = get_param([M '/Constellation Diagram2'], 'ScopeConfiguration');
        sc.OpenAtSimulationStart = true; sc.SymbolsToDisplaySource = 'Property'; sc.SymbolsToDisplay = '2000';
        sc.Position = '[100 100 560 560]';
        sc.Title = sprintf('%s - Eb/N0 = %d dB', upper(extractAfter(M, 'ber_')), e);
        set_param([M '/AWGN Channel'], 'EbNo', num2str(e));
        set_param([M '/Error Rate Calculation'], 'stop', 'off');
        set_param(M, 'StopTime', '2');
        sim(M);
        pause(2);
        out = fullfile(here, sprintf('ber_const_%s_%ddB_raw.png', extractAfter(M, 'ber_'), e));
        scr = System.Windows.Forms.Screen.PrimaryScreen.Bounds;
        bmp = System.Drawing.Bitmap(scr.Width, scr.Height);
        g = System.Drawing.Graphics.FromImage(bmp);
        g.CopyFromScreen(0, 0, 0, 0, bmp.Size);
        bmp.Save(out, System.Drawing.Imaging.ImageFormat.Png);
        g.Dispose(); bmp.Dispose();
        fprintf('saved %s\n', out);
        bdclose all;
    end
end
end
