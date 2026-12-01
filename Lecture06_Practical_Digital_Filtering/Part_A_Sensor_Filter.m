
clear;
clc;
close all;

%% PART A - Filter a Sensor Signal

%% 1. Create the sensor signal

Fs = 1000;
t = (0:1/Fs:2-1/Fs)';

rng(7);

% Clean sensor signal
clean = sin(2*pi*5*t) + 0.35*sin(2*pi*12*t);

% Interference and random noise
noise = 0.35*sin(2*pi*50*t) ...
      + 0.20*sin(2*pi*137*t) ...
      + 0.25*randn(size(t));

% Noisy sensor signal
x = clean + noise;


%% 2. Design and apply FIR and IIR filters

fc = 20;

% FIR low-pass filter (order 60)
bFIR = fir1(60, fc/(Fs/2), 'low');

% IIR Butterworth low-pass filter (order 4)
[bIIR,aIIR] = butter(4, fc/(Fs/2), 'low');

% Apply zero-phase filtering
yFIR = filtfilt(bFIR, 1, x);
yIIR = filtfilt(bIIR, aIIR, x);


%% 3. Plot time-domain comparison

figure;

plot(t, clean, 'k', 'LineWidth', 2);
hold on;

plot(t, x, 'Color', [0.7 0.7 0.7]);
plot(t, yFIR, 'b', 'LineWidth', 1.5);
plot(t, yIIR, 'r', 'LineWidth', 1.5);

grid on;

xlim([0 0.2]);

xlabel('Time (s)');
ylabel('Amplitude');

title('Sensor Signal - Time Domain Comparison');

legend('Clean', 'Noisy', 'FIR', 'IIR');

saveas(gcf, 'sensor-time-comparison.png');


%% 4. Plot frequency responses

[HFIR, f] = freqz(bFIR, 1, 2048, Fs);
[HIIR, ~] = freqz(bIIR, aIIR, 2048, Fs);

figure;

plot(f, 20*log10(abs(HFIR)+eps), 'b', ...
    'LineWidth', 1.5);
hold on;

plot(f, 20*log10(abs(HIIR)+eps), 'r', ...
    'LineWidth', 1.5);

xline(20, '--k', '20 Hz');

grid on;

xlabel('Frequency (Hz)');
ylabel('Magnitude (dB)');

title('FIR and IIR Frequency Responses');

legend('FIR', 'IIR', '20 Hz cutoff');

xlim([0 200]);
ylim([-100 5]);

saveas(gcf, 'sensor-frequency-response.png');


%% 5. Calculate single-sided amplitude spectra

N = length(x);

fAxis = Fs*(0:N/2)/N;

% FFT of noisy signal
X = abs(fft(x)/N);

% FFT of FIR output
YFIR = abs(fft(yFIR)/N);

% FFT of IIR output
YIIR = abs(fft(yIIR)/N);

% Single-sided spectra
X = X(1:N/2+1);
YFIR = YFIR(1:N/2+1);
YIIR = YIIR(1:N/2+1);

% Double non-DC and non-Nyquist amplitudes
X(2:end-1) = 2*X(2:end-1);
YFIR(2:end-1) = 2*YFIR(2:end-1);
YIIR(2:end-1) = 2*YIIR(2:end-1);


%% 6. Plot spectra

figure;

plot(fAxis, X, 'k', 'LineWidth', 1);
hold on;

plot(fAxis, YFIR, 'b', 'LineWidth', 1.5);
plot(fAxis, YIIR, 'r', 'LineWidth', 1.5);

grid on;

xlabel('Frequency (Hz)');
ylabel('Amplitude');

title('Sensor Signal - Amplitude Spectra');

legend('Noisy', 'FIR', 'IIR');

xlim([0 160]);

saveas(gcf, 'sensor-spectra.png');


%% 7. Calculate RMSE

rmseNoisy = sqrt(mean((x-clean).^2));

rmseFIR = sqrt(mean((yFIR-clean).^2));

rmseIIR = sqrt(mean((yIIR-clean).^2));

% Display results
disp(' ');
disp('===== RMSE RESULTS =====');

fprintf('Noisy RMSE: %.4f\n', rmseNoisy);
fprintf('FIR RMSE:   %.4f\n', rmseFIR);
fprintf('IIR RMSE:   %.4f\n', rmseIIR);


%% 8. Create RMSE table

Filter = {'Noisy'; 'FIR'; 'IIR'};

RMSE = [rmseNoisy; rmseFIR; rmseIIR];

results = table(Filter, RMSE);

disp(results);


%% 9. Display MATLAB information

disp(' ');
disp('===== MATLAB VERSION =====');

disp(version);

disp('===== TOOLBOX INFORMATION =====');

ver signal;


%% 10. Compare filter coefficient counts

fprintf('\nFIR coefficients: %d\n', length(bFIR));

fprintf('IIR numerator coefficients: %d\n', length(bIIR));

fprintf('IIR denominator coefficients: %d\n', length(aIIR));
