function qpsk_shot(blk, file, pos)
% Chup cua so Scope / Spectrum Analyzer (da mo) cua block blk bang java.awt.Robot
% pos = [left bottom width height] (don vi logic cua MATLAB)
sd = get(0,'ScreenSize'); rb = java.awt.Robot;
s = rb.createScreenCapture(java.awt.Rectangle(0,0,1,1)); %#ok<NASGU>
tk = java.awt.Toolkit.getDefaultToolkit.getScreenSize;
sc = double(tk.width)/sd(3);
x = round(pos(1)*sc); y = round((sd(4)-(pos(2)+pos(4)))*sc);
w = round(pos(3)*sc); h = round(pos(4)*sc);
for q=1:2, try, set_param(blk,'Open','on'); catch, try, open_system(blk); catch, end, end, pause(0.4); end
img = rb.createScreenCapture(java.awt.Rectangle(x,y,w,h));
px = reshape(typecast(img.getRGB(0,0,w,h,[],0,w),'uint8'),4,w,h);
a = permute(px(3:-1:1,:,:),[3 2 1]);
imwrite(a,file);
end
