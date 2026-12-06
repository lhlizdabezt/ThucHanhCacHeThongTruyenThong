function bfsk_build_5_8(rolloff)
% Hinh 5.8 - Pho tin hieu dieu che BFSK (2 bo loc Raised Cosine Transmit)
if nargin<1, rolloff = 1; end
m = 'bfsk_hinh5_8';
if bdIsLoaded(m), close_system(m,0); end
new_system(m); open_system(m);
load_system('commrandsrc3'); load_system('dspsnks4'); load_system('commfilt2');
nl = newline;
set_param(m,'Solver','FixedStepDiscrete','FixedStep','1/100000','StopTime','1');
add = @(src,name,pos) add_block(src,[m '/' name],'Position',pos);
add(['commrandsrc3/Bernoulli Binary' nl 'Generator'],'Bernoulli Binary Generator',[40 150 120 190]);
set_param([m '/Bernoulli Binary Generator'],'ProbabilityOfZero','0.5','SeedSource','Auto','SampleTime','1/1000');
add('simulink/Sources/Constant','Constant',[40 310 80 340]); set_param([m '/Constant'],'Value','-1');
add('simulink/Math Operations/Sum','Add1',[200 295 230 335]); set_param([m '/Add1'],'Inputs','++','IconShape','rectangular');
add('simulink/Math Operations/Gain','Gain',[265 300 310 330]); set_param([m '/Gain'],'Gain','-1');
rcn = {'Raised Cosine Transmit Filter','Raised Cosine Transmit Filter1'};
pos = {[360 140 450 200],[360 320 450 380]};
for k=1:2
    add(['commfilt2/Raised Cosine' nl 'Transmit Filter'],rcn{k},pos{k});
    set_param([m '/' rcn{k}],'R',num2str(rolloff),'filtSpan','10','N','10','filterGain','1', ...
        'InputProcessing','Columns as channels (frame based)','RateOptions','Allow multirate processing');
end
add('simulink/Sources/Sine Wave','Sine Wave1',[470 225 530 255]);
add('simulink/Sources/Sine Wave','Sine Wave2',[470 395 530 425]);
set_param([m '/Sine Wave1'],'Amplitude','1','Frequency','2*pi*10000','SampleTime','1/100000');
set_param([m '/Sine Wave2'],'Amplitude','1','Frequency','2*pi*15000','SampleTime','1/100000');
add('simulink/Math Operations/Product','Product1',[570 150 600 190]);
add('simulink/Math Operations/Product','Product2',[570 330 600 370]);
add('simulink/Math Operations/Sum','Add2',[690 245 720 285]); set_param([m '/Add2'],'Inputs','++','IconShape','rectangular');
add('simulink/Sinks/Scope','Scope',[400 20 440 80]); set_param([m '/Scope'],'NumInputPorts','2','OpenAtSimulationStart','off');
add(['dspsnks4/Spectrum' nl 'Analyzer'],'Spectrum Analyzer1',[700 60 750 110]);
add(['dspsnks4/Spectrum' nl 'Analyzer'],'Spectrum Analyzer2',[800 245 850 295]);
ln(m,'Bernoulli Binary Generator',1,'Raised Cosine Transmit Filter',1,150);
ln(m,'Bernoulli Binary Generator',1,'Add1',1,135);
ln(m,'Constant',1,'Add1',2,130);
ln(m,'Add1',1,'Gain',1);
ln(m,'Gain',1,'Raised Cosine Transmit Filter1',1);
ln(m,'Raised Cosine Transmit Filter',1,'Product1',1,500);
ln(m,'Sine Wave1',1,'Product1',2,550);
ln(m,'Raised Cosine Transmit Filter1',1,'Product2',1,500);
ln(m,'Sine Wave2',1,'Product2',2,550);
ln(m,'Product1',1,'Add2',1,650);
ln(m,'Product2',1,'Add2',2,650);
ln(m,'Add2',1,'Spectrum Analyzer2',1);
ln(m,'Raised Cosine Transmit Filter',1,'Spectrum Analyzer1',1,640);
ln(m,'Bernoulli Binary Generator',1,'Scope',1,150);
ln(m,'Raised Cosine Transmit Filter',1,'Scope',2,480);
bl=find_system(m,'SearchDepth',1,'Type','Block'); for i=1:numel(bl), set_param(bl{i},'ShowName','on'); end
set_param([m '/Sine Wave1'],'AttributesFormatString','Sine Wave1 (10 kHz)'); set_param([m '/Sine Wave2'],'AttributesFormatString','Sine Wave2 (15 kHz)');
for i=1:numel(bl), if isempty(get_param(bl{i},'AttributesFormatString')), set_param(bl{i},'AttributesFormatString',get_param(bl{i},'Name')); end, end
save_system(m, fullfile(fileparts(mfilename('fullpath')),[m '.slx']));
end

function ln(m,src,so,dst,di,midx)
    ps = get_param([m '/' src],'PortHandles'); pd = get_param([m '/' dst],'PortHandles');
    a = get_param(ps.Outport(so),'Position'); b = get_param(pd.Inport(di),'Position');
    if nargin<6 || isempty(midx), midx = (a(1)+b(1))/2; end
    if a(2)==b(2), pts=[a;b]; else, pts=[a; midx a(2); midx b(2); b]; end
    add_line(m,pts);
end
