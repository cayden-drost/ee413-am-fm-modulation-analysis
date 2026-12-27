function plot_comparison_metrics(resultsDir)
% Plot all numeric AM/FM comparison metrics without rerunning Simulink.
% Click Run, or use plot_comparison_metrics('path/to/results').
base=fileparts(mfilename('fullpath'));
if nargin<1 || isempty(resultsDir), resultsDir=fullfile(base,'results'); end
B=readtable(fullfile(resultsDir,'BER.csv'));
A=readtable(fullfile(resultsDir,'analog.csv'));
outDir=fullfile(base,'figures'); if ~isfolder(outDir), mkdir(outDir); end
systems={'AM','FM'}; colors=[0.08 0.35 0.65;0.85 0.32 0.10];
% BER: show measured nonzero values and approximate Wilson intervals.
f=figure('Color','w','Name','BER comparison'); ax=axes(f); hold(ax,'on');
for j=1:2
 T=sortrows(B(strcmp(string(B.System),systems{j}),:),'SampleSNR_dB');
 p=T.BER>0; z=~p;
 plot(ax,nan,nan,'-o','Color',colors(j,:),'DisplayName',systems{j});
 errorbar(ax,T.SampleSNR_dB(p),T.BER(p),T.BER(p)-T.CI95_Low(p), ...
  T.CI95_High(p)-T.BER(p),'-o','Color',colors(j,:),'HandleVisibility','off');
 scatter(ax,T.SampleSNR_dB(z)+(j-1.5)*0.3,T.CI95_High(z),55,colors(j,:),'v','filled','HandleVisibility','off');
end
set(ax,'YScale','log'); grid(ax,'on'); legend(ax,'Location','best');
xlabel(ax,'Channel sample SNR (dB)'); ylabel(ax,'Bit error rate');
title(ax,{'Bit error rate versus channel SNR','Triangles: zero errors, plotted at 95% upper bounds; slight horizontal offset'});
export(f,outDir,'01_BER');
curve(B,'Errors','Bit errors','Observed bit errors','02_Bit_errors',false,outDir,systems,colors);
curve(A,'OutputSNDR_dB','Output SNDR (dB)','Recovered signal quality: noise and distortion','03_Output_SNDR',false,outDir,systems,colors);
curve(A,'OutputNoiseSNR_dB','Output noise SNR (dB)','Noise immunity relative to noiseless recovery','04_Output_noise_SNR',false,outDir,systems,colors);
curve(A,'MSE','Mean squared error','Reconstruction error versus channel SNR','05_MSE',true,outDir,systems,colors);
metric(A,'OccupiedBW99_Hz',1e-3,'Occupied bandwidth (kHz)','Analog two-tone: central 99% power bandwidth','06_Analog_bandwidth',outDir,systems,colors);
metric(B,'OccupiedBW99_Hz',1e-3,'Occupied bandwidth (kHz)','Binary message: central 99% power bandwidth','07_Digital_bandwidth',outDir,systems,colors);
metric(B,'BitsPerSecondPerHz',1,'Bit rate / bandwidth (bit/s/Hz)','Binary-message spectral efficiency','08_Bandwidth_efficiency',outDir,systems,colors);
metric(A,'EnvelopePower',1,'Normalized mean envelope power','Transmit signal power (not DC consumption)','09_Transmit_power',outDir,systems,colors);
metric(A,'PAPR_dB',1,'Peak-to-average power ratio (dB)','Transmit-envelope PAPR','10_PAPR',outDir,systems,colors);
fprintf('Saved 10 figures (PNG and vector PDF) to %s\n',outDir);
end
function curve(T,col,yl,ttl,name,islog,outDir,systems,colors)
f=figure('Color','w','Name',ttl); ax=axes(f); hold(ax,'on');
for j=1:2
 S=sortrows(T(strcmp(string(T.System),systems{j}),:),'SampleSNR_dB');
 assert(~isempty(S),'Missing %s rows.',systems{j});
 plot(ax,S.SampleSNR_dB,S.(col),'-o','Color',colors(j,:),'LineWidth',1.7,'DisplayName',systems{j});
end
if islog, set(ax,'YScale','log'); end
grid(ax,'on'); legend(ax,'Location','best'); xlabel(ax,'Channel sample SNR (dB)'); ylabel(ax,yl); title(ax,ttl); export(f,outDir,name);
end
function metric(T,col,scale,yl,ttl,name,outDir,systems,colors)
vals=zeros(1,2);
for j=1:2
 v=T.(col)(strcmp(string(T.System),systems{j}))*scale;
 assert(~isempty(v),'Missing %s rows.',systems{j});
 % Do not silently average different measurements into a single bar.
 if max(abs(v-v(1)))>1e-8*max(1,abs(v(1)))
  T.(col)=T.(col)*scale; curve(T,col,yl,ttl,name,false,outDir,systems,colors); return
 end
 vals(j)=v(1);
end
f=figure('Color','w','Name',ttl); ax=axes(f);
b=bar(ax,1:2,vals,0.55,'FaceColor','flat'); b.CData=colors;
set(ax,'XTick',1:2,'XTickLabel',systems); grid(ax,'on'); ylabel(ax,yl); title(ax,ttl);
ylim(ax,[0 max(1e-3,max(vals))*1.22]);
for j=1:2, text(ax,j,vals(j)+max(1e-3,max(vals))*0.04,sprintf('%.4g',vals(j)),'HorizontalAlignment','center'); end
export(f,outDir,name);
end
function export(f,outDir,name)
set(f,'Position',[100 100 1100 650]); drawnow;
exportgraphics(f,fullfile(outDir,[name '.png']),'Resolution',200);
exportgraphics(f,fullfile(outDir,[name '.pdf']),'ContentType','vector');
end
