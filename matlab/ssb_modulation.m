%% ========================================================================
%  SSB Modulation (Single Sideband)
%  Author: Mohamed Alaa
%  GitHub: https://github.com/MohamedAlaaCommAI
%  Description: Demonstrates SSB modulation using the Hilbert transform
%               method (phasing method) for upper and lower sideband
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

% Hilbert transform of message signal (phase-shifted by -90 degrees)
m_h = imag(hilbert(m_t));   % = Am * sin(2*pi*fm*t) for a cosine

% Carrier signal
c_t = Ac * cos(2*pi*fc*t);
s_t = Ac * sin(2*pi*fc*t);   % Quadrature carrier

% SSB-USB: s_USB(t) = m(t)*cos(2*pi*fc*t) - m_h(t)*sin(2*pi*fc*t)
s_usb = m_t .* c_t - m_h .* s_t;

% SSB-LSB: s_LSB(t) = m(t)*cos(2*pi*fc*t) + m_h(t)*sin(2*pi*fc*t)
s_lsb = m_t .* c_t + m_h .* s_t;

%% --- Frequency Domain ---
N = length(t);
f = (-fs/2 : fs/N : fs/2 - fs/N);

M_f = fftshift(fft(m_t, N)/N);
S_usb_f = fftshift(fft(s_usb, N)/N);
S_lsb_f = fftshift(fft(s_lsb, N)/N);
S_dsb_f = fftshift(fft(m_t .* c_t, N)/N);  % DSB-SC for comparison

%% --- Plotting ---
figure('Name', 'SSB Modulation', 'Position', [100 100 1200 900]);

% Time Domain - Message Signal
subplot(3,2,1);
plot(t, m_t, 'b', 'LineWidth', 1.5);
title('Message Signal m(t)');
xlabel('Time (s)');
ylabel('Amplitude');
grid on;
xlim([0 0.3]);

% Time Domain - SSB-USB
subplot(3,2,2);
plot(t, s_usb, 'Color', [0.8 0.2 0], 'LineWidth', 1.5);
title('SSB-USB Signal');
xlabel('Time (s)');
ylabel('Amplitude');
grid on;
xlim([0 0.3]);

% Time Domain - SSB-LSB
subplot(3,2,3);
plot(t, s_lsb, 'Color', [0 0.5 0.8], 'LineWidth', 1.5);
title('SSB-LSB Signal');
xlabel('Time (s)');
ylabel('Amplitude');
grid on;
xlim([0 0.3]);

% Frequency Domain - DSB-SC (for comparison)
subplot(3,2,4);
plot(f, abs(S_dsb_f), 'Color', [0 0.6 0], 'LineWidth', 1.5);
title('DSB-SC Spectrum (Both Sidebands)');
xlabel('Frequency (Hz)');
ylabel('|S(f)|');
grid on;
xlim([-80 80]);

% Frequency Domain - SSB-USB
subplot(3,2,5);
plot(f, abs(S_usb_f), 'Color', [0.8 0.2 0], 'LineWidth', 1.5);
title('SSB-USB Spectrum (Upper Sideband Only)');
xlabel('Frequency (Hz)');
ylabel('|S_{USB}(f)|');
grid on;
xlim([-80 80]);

% Frequency Domain - SSB-LSB
subplot(3,2,6);
plot(f, abs(S_lsb_f), 'Color', [0 0.5 0.8], 'LineWidth', 1.5);
title('SSB-LSB Spectrum (Lower Sideband Only)');
xlabel('Frequency (Hz)');
ylabel('|S_{LSB}(f)|');
grid on;
xlim([-80 80]);

sgtitle('SSB Modulation: Upper & Lower Sideband', 'FontSize', 15, 'FontWeight', 'bold');

%% --- Save Figure ---
saveas(gcf, '../output/ssb_modulation_output.png');
fprintf('SSB Modulation complete. Figure saved.\n');
