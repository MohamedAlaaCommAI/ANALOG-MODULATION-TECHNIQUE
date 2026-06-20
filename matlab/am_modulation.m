%% ========================================================================
%  AM Modulation (Amplitude Modulation)
%  Author: Mohamed Alaa
%  GitHub: https://github.com/MohamedAlaaCommAI
%  Description: Demonstrates Amplitude Modulation with carrier signal
%               and shows time-domain & frequency-domain representations
%% ========================================================================

clear; clc; close all;

%% --- Parameters ---
fm  = 5;            % Message signal frequency (Hz)
fc  = 50;           % Carrier frequency (Hz)
Am  = 1;            % Message amplitude
Ac  = 1;            % Carrier amplitude
ka  = 0.8;          % Modulation index (0 < ka <= 1 for standard AM)
fs  = 1000;         % Sampling frequency (Hz)
t   = 0:1/fs:0.5;   % Time vector (0.5 seconds)

%% --- Signal Generation ---
% Message signal
m_t = Am * cos(2*pi*fm*t);

% Carrier signal
c_t = Ac * cos(2*pi*fc*t);

% AM Modulated signal: s(t) = Ac[1 + ka*m(t)] * cos(2*pi*fc*t)
s_am = Ac * (1 + ka * m_t) .* cos(2*pi*fc*t);

%% --- Frequency Domain ---
N = length(t);
f = (-fs/2 : fs/N : fs/2 - fs/N);

M_f = fftshift(fft(m_t, N)/N);
C_f = fftshift(fft(c_t, N)/N);
S_am_f = fftshift(fft(s_am, N)/N);

%% --- Plotting ---
figure('Name', 'AM Modulation', 'Position', [100 100 1200 800]);

% Time Domain - Message Signal
subplot(3,2,1);
plot(t, m_t, 'b', 'LineWidth', 1.5);
title('Message Signal m(t)');
xlabel('Time (s)');
ylabel('Amplitude');
grid on;
xlim([0 0.3]);

% Time Domain - Carrier Signal
subplot(3,2,2);
plot(t, c_t, 'r', 'LineWidth', 1.5);
title('Carrier Signal c(t)');
xlabel('Time (s)');
ylabel('Amplitude');
grid on;
xlim([0 0.1]);

% Time Domain - AM Signal
subplot(3,2,3);
plot(t, s_am, 'm', 'LineWidth', 1.5);
hold on;
plot(t, Ac*(1 + ka*m_t), 'k--', 'LineWidth', 1.2);  % Envelope
plot(t, -Ac*(1 + ka*m_t), 'k--', 'LineWidth', 1.2);  % Envelope
title('AM Modulated Signal s(t)');
xlabel('Time (s)');
ylabel('Amplitude');
grid on;
xlim([0 0.3]);
legend('AM Signal', 'Envelope');

% Frequency Domain - Message Signal
subplot(3,2,4);
plot(f, abs(M_f), 'b', 'LineWidth', 1.5);
title('Spectrum of m(t)');
xlabel('Frequency (Hz)');
ylabel('|M(f)|');
grid on;
xlim([-20 20]);

% Frequency Domain - AM Signal
subplot(3,2,5);
plot(f, abs(S_am_f), 'm', 'LineWidth', 1.5);
title('Spectrum of AM Signal');
xlabel('Frequency (Hz)');
ylabel('|S_{AM}(f)|');
grid on;
xlim([-80 80]);

% Modulation Parameters Display
subplot(3,2,6);
axis off;
text(0.1, 0.8, sprintf('AM Modulation Parameters'), 'FontSize', 14, 'FontWeight', 'bold');
text(0.1, 0.65, sprintf('Message Freq (f_m) = %d Hz', fm), 'FontSize', 11);
text(0.1, 0.53, sprintf('Carrier Freq (f_c)  = %d Hz', fc), 'FontSize', 11);
text(0.1, 0.41, sprintf('Modulation Index (ka) = %.2f', ka), 'FontSize', 11);
text(0.1, 0.29, sprintf('Message Amp (Am)  = %.1f', Am), 'FontSize', 11);
text(0.1, 0.17, sprintf('Carrier Amp (Ac)  = %.1f', Ac), 'FontSize', 11);
text(0.1, 0.05, sprintf('Bandwidth = 2*f_m = %d Hz', 2*fm), 'FontSize', 11, 'Color', [0.8 0 0]);

%% --- Save Figure ---
saveas(gcf, '../output/am_modulation_output.png');
fprintf('AM Modulation complete. Figure saved.\n');
