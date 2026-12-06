% Chup Spectrum Analyzer1/2 cua Hinh 5.10 cho roll-off 1 va 0.5, do bang thong tu pho
function bpsk_capture_p6()
here = fileparts(mfilename('fullpath')); m = 'bpsk_p6';
fid = fopen(fullfile(here,'bpsk_p6_measure.txt'),'w');
for r = [1 0.5]
    tag = strrep(num2str(r),'.','');
    bpsk_build_p6(r);
    if r==1
        print(['-s' m],'-dpng','-r200',fullfile(here,'bpsk_p6_diagram.png'));
    end
    set_param(m,'StopTime','2');
    sa1 = get_param([m '/Spectrum Analyzer1'],'ScopeConfiguration');
    sa2 = get_param([m '/Spectrum Analyzer2'],'ScopeConfiguration');
    cfg(sa1,[0 5000],'Spectrum Analyzer1 - pho dai goc (sau Re)');
    cfg(sa2,[5000 15000],'Spectrum Analyzer2 - pho dai qua (sau Product)');
    sa1.Position=[100 100 800 480]; sa2.Position=[100 100 800 480];
    sa1.OpenAtSimulationStart=true; sa2.OpenAtSimulationStart=false;
    sim(m); pause(2);
    shoot(sa1.Position, fullfile(here,sprintf('bpsk_p6_sa1_r%s.png',tag)));
    d1 = getSpectrumData(sa1);
    sa1.OpenAtSimulationStart=false; sa1.Visible=false; pause(1);
    sa2.OpenAtSimulationStart=true;
    sim(m); pause(2);
    shoot(sa2.Position, fullfile(here,sprintf('bpsk_p6_sa2_r%s.png',tag)));
    d2 = getSpectrumData(sa2);
    sa2.OpenAtSimulationStart=false; sa2.Visible=false; pause(1);
    for k=1:2
        if k==1, d=d1; else, d=d2; end
        f=d.FrequencyVector{1}; p=d.Spectrum{1}; pk=max(p);
        for th=[3 20 40]
            idx=find(p>pk-th);
            fprintf(fid,'r=%.1f SA%d thresh -%d dB: fmin=%.0f fmax=%.0f (peak %.1f dBm)\n',r,k,th,min(f(idx)),max(f(idx)),pk);
        end
    end
    save_system(m,fullfile(here,[m '.slx']));
    if r==1, copyfile(fullfile(here,[m '.slx']),fullfile(here,'bpsk_p6_r1.slx')); end
end
fclose(fid);
end

function cfg(sa,span,tt)
sa.PlotAsTwoSidedSpectrum=false;
sa.Method='Welch';
sa.RBWSource='Property'; sa.RBW='20';
sa.SpectrumUnits='dBm';
sa.FrequencySpan='Start and stop frequencies';
sa.StartFrequency=num2str(span(1)); sa.StopFrequency=num2str(span(2));
sa.AxesScaling='Auto'; sa.Title=tt; sa.ShowGrid=true;
end

function shoot(P, file)
s = 1.5;
x0 = round(P(1)*s); x1 = round(P(3)*s)+2;
bot = round((1067-P(2))*s); h = round(P(4)*s)+44;
rect = java.awt.Rectangle(x0, bot-h, x1, h);
r = java.awt.Robot; img = r.createScreenCapture(rect);
w = rect.width; hh = rect.height; px = img.getRGB(0,0,w,hh,[],0,w);
px = typecast(int32(px),'uint32');
R = reshape(bitshift(bitand(px,uint32(16711680)),-16),w,hh)';
G = reshape(bitshift(bitand(px,uint32(65280)),-8),w,hh)';
B = reshape(bitand(px,uint32(255)),w,hh)';
imwrite(cat(3,uint8(R),uint8(G),uint8(B)),file);
end
