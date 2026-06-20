%% ========================================================================
%  DSB-SC Modulation (Double Sideband Suppressed Carrier)
%  Author: Mohamed Alaa
%  GitHub: https://github.com/MohamedAlaaCommAI
%  Description: Demonstrates DSB-SC modulation where the carrier is
%               suppressed and only sidebands are transmitted
%% ========================================================================

clear; clc; close all;

%% --- Parameters ---
fm  = 5;            % Message signal frequency (Hz)
fc  = 50;           % Carrier frequency (Hz)
Am  = 1;            % Message amplitude
Ac  = 1;            % Carrier amplitude
fs  = 1000;         % Sampling frequency (Hz)
t   = 0:1/fs:0.5;   % Time vector (0.5 seconds)

%% --- Signal Generation ---
% Message signal
m_t = Am * cos(2*pi*fm*t);

% Carrier signal
c_t = Ac * cos(2*pi*fc*t);

% DSB-SC Modulated signal: s(t) = m(t) * c(t)
s_dsb = m_t .* c_t;

%% --- Frequency Domain ---
N = length(t);
f = (-fs/2 : fs/N : fs/2 - fs/N);

M_f = fftshift(fft(m_t, N)/N);
C_f = fftshift(fft(c_t, N)/N);
S_dsb_f = fftshift(fft(s_dsb, N)/N);

%% --- Coherent Demodulation ---
% Multiply by carrier
v_t = s_dsb .* c_t;

% Low-pass filter
[b, a_filt] = butter(6, 2*fm/(fs/2));
m_demod = filter(b, a_filt, v_t) * 2;  % Scale factor

%% --- Plotting ---
figure('Name', 'DSB-SC Modulation', 'Position', [100 100 1200 900]);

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

% Time Domain - DSB-SC Signal
subplot(3,2,3);
plot(t, s_dsb, 'Color', [0 0.6 0], 'LineWidth', 1.5);
hold on;
plot(t, m_t, 'b--', 'LineWidth', 1.0);
plot(t, -m_t, 'b--', 'LineWidth', 1.0);
title('DSB-SC Modulated Signal s(t)');
xlabel('Time (s)');
ylabel('Amplitude');
grid on;
xlim([0 0.3]);
legend('DSB-SC', 'Envelope \pm m(t)');

% Frequency Domain - DSB-SC Signal
subplot(3,2,4);
plot(f, abs(S_dsb_f), 'Color', [0 0.6 0], 'LineWidth', 1.5);
title('Spectrum of DSB-SC Signal');
xlabel('Frequency (Hz)');
ylabel('|S_{DSB}(f)|');
grid on;
xlim([-80 80]);

% Time Domain - Demodulated Signal
subplot(3,2,5);
plot(t, m_t, 'b--', 'LineWidth', 1.2);
hold on;
plot(t, m_demod, 'r', 'LineWidth', 1.5);
title('Coherent Demodulation');
xlabel('Time (s)');
ylabel('Amplitude');
grid on;
xlim([0.05 0.4]);
legend('Original m(t)', 'Demodulated');

% Parameters Display
subplot(3,2,6);
axis off;
text(0.1, 0.8, sprintf('DSB-SC Modulation Parameters'), 'FontSize', 14, 'FontWeight', 'bold');
text(0.1, 0.65, sprintf('Message Freq (f_m) = %d Hz', fm), 'FontSize', 11);
text(0.1, 0.53, sprintf('Carrier Freq (f_c)  = %d Hz', fc), 'FontSize', 11);
text(0.1, 0.41, sprintf('Message Amp (Am)  = %.1f', Am), 'FontSize', 11);
text(0.1, 0.29, sprintf('Carrier Amp (Ac)  = %.1f', Ac), 'FontSize', 11);
text(0.1, 0.17, sprintf('s(t) = m(t) \times c(t)'), 'FontSize', 11);
text(0.1, 0.05, sprintf('No carrier component in spectrum!'), 'FontSize', 11, 'Color', [0.8 0 0]);

%% --- Save Figure ---
saveas(gcf, '../output/dsb_sc_modulation_output.png');
fprintf('DSB-SC Modulation complete. Figure saved.\n');
