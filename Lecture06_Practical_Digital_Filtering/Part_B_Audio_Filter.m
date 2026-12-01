
clear;
clc;
close all;

%% PART B - Reduce 50 Hz Hum in Audio

%% 1. Load Handel audio

load handel;

xClean = y(:);

% Check sample rate
if Fs <= 102
    error('Sampling frequency is too low');
end

% Create time values
tAudio = (0:length(xClean)-1)'/Fs;

% Display audio information
fprintf('Sampling frequency: %d Hz\n', Fs);
fprintf('Duration: %.2f seconds\n', length(xClean)/Fs);


%% 2. Add 50 Hz hum

xHum = xClean + 0.15*sin(2*pi*50*tAudio);


%% 3. Design narrow band-stop filter

[bN,aN] = butter(2,[49 51]/(Fs/2),'stop');

% Apply filter
yAudio = filtfilt(bN,aN,xHum);


%% 4. Design wider band-stop filter

[bW,aW] = butter(2,[45 55]/(Fs/2),'stop');

% Apply wider filter
yWide = filtfilt(bW,aW,xHum);


%% 5. Compare audio waveforms

figure;

plot(tAudio, xClean, 'k', 'LineWidth', 1.5);
hold on;

plot(tAudio, xHum, 'Color', [0.7 0.7 0.7]);
plot(tAudio, yAudio, 'b', 'LineWidth', 1.2);
plot(tAudio, yWide, 'r', 'LineWidth', 1.2);

grid on;

xlim([0 0.2]);

xlabel('Time (s)');
ylabel('Amplitude');

title('Audio Waveform Comparison');

legend('Clean', 'With 50 Hz Hum', ...
       'Narrow Filter', 'Wide Filter');

saveas(gcf,'audio-waveform-comparison.png');


%% 6. Calculate audio spectra

N = length(xClean);

f = Fs*(0:floor(N/2))/N;

% FFT amplitudes
XClean = abs(fft(xClean)/N);
XHum = abs(fft(xHum)/N);
YNarrow = abs(fft(yAudio)/N);
YWide = abs(fft(yWide)/N);

% Single-sided spectra
XClean = XClean(1:length(f));
XHum = XHum(1:length(f));
YNarrow = YNarrow(1:length(f));
YWide = YWide(1:length(f));

% Double amplitudes except DC and Nyquist (if present)
idx = 2:length(f);
if mod(N,2) == 0
    idx = 2:length(f)-1;
end

XClean(idx) = 2*XClean(idx);
XHum(idx) = 2*XHum(idx);
YNarrow(idx) = 2*YNarrow(idx);
YWide(idx) = 2*YWide(idx);


%% 7. Plot audio spectra

figure;

plot(f, XClean, 'k', 'LineWidth', 1.5);
hold on;

plot(f, XHum, 'Color', [0.6 0.6 0.6]);
plot(f, YNarrow, 'b', 'LineWidth', 1.2);
plot(f, YWide, 'r', 'LineWidth', 1.2);

grid on;

xlim([0 150]);

xlabel('Frequency (Hz)');
ylabel('Amplitude');

title('Audio Amplitude Spectra');

legend('Clean', 'With Hum', ...
       'Narrow Filter', 'Wide Filter');

saveas(gcf,'audio-spectrum-comparison.png');



%% 8. Measure filter attenuation at 50 Hz

% Evaluate the filters at exactly 50 Hz
HN = freqz(bN, aN, [50 50], Fs);
HW = freqz(bW, aW, [50 50], Fs);

% Take one frequency-response value
HN = HN(1);
HW = HW(1);

% Effective attenuation after filtfilt
attN = 40*log10(max(abs(HN), eps));
attW = 40*log10(max(abs(HW), eps));

fprintf('\n===== 50 Hz FILTER ATTENUATION =====\n');
fprintf('Narrow filter: %.2f dB\n', attN);
fprintf('Wide filter:   %.2f dB\n', attW);


%% 9. Plot filter frequency responses

[HNplot,fn] = freqz(bN,aN,4096,Fs);
[HWplot,fw] = freqz(bW,aW,4096,Fs);

figure;

plot(fn,20*log10(abs(HNplot)+eps), ...
    'b','LineWidth',1.5);
hold on;

plot(fw,20*log10(abs(HWplot)+eps), ...
    'r','LineWidth',1.5);

xline(50,'--k','50 Hz');

grid on;

xlim([35 65]);
ylim([-100 5]);

xlabel('Frequency (Hz)');
ylabel('Magnitude (dB)');

title('Narrow and Wide Band-Stop Filters');

legend('49-51 Hz','45-55 Hz','50 Hz');

saveas(gcf,'audio-filter-responses.png');


%% 10. Listen to audio

% Same gain for fair playback
gain = 0.7/max(abs([xHum; yAudio; yWide]));

disp('Playing audio with hum...');
sound(gain*xHum,Fs);

pause(length(xHum)/Fs+1);

disp('Playing narrow filtered audio...');
sound(gain*yAudio,Fs);

pause(length(yAudio)/Fs+1);

disp('Playing wide filtered audio...');
sound(gain*yWide,Fs);


%% 11. Display MATLAB information

disp(' ');
disp('===== MATLAB VERSION =====');
disp(version);

disp('===== SIGNAL PROCESSING TOOLBOX =====');
ver signal;
