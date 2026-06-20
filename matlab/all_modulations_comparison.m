%% ========================================================================
%  All Modulations Comparison
%  Author: Mohamed Alaa
%  GitHub: https://github.com/MohamedAlaaCommAI
%  Description: Side-by-side comparison of AM, DSB-SC, SSB, FM, and PM
%               modulation techniques with time-domain and spectrum views
%% ========================================================================

clear; clc; close all;

%% --- Common Parameters ---
fm  = 5;            % Message signal frequency (Hz)
fc  = 50;           % Carrier frequency (Hz)
Am  = 1;            % Message amplitude
Ac  = 1;            % Carrier amplitude
fs  = 2000;         % Sampling frequency (Hz)
t   = 0:1/fs:0.5;   % Time vector

%% --- Signal Generation ---
m_t = Am * cos(2*pi*fm*t);       % Message
c_t = Ac * cos(2*pi*fc*t);       % Carrier

% AM
ka = 0.8;
s_am = Ac * (1 + ka * m_t) .* c_t;

% DSB-SC
s_dsb = m_t .* c_t;

% SSB-USB
m_h = imag(hilbert(m_t));
s_t = sin(2*pi*fc*t);
s_usb = m_t .* c_t - m_h .* s_t;

% FM
kf = 30;
phi_fm = 2*pi*kf * cumtrapz(t, m_t);
s_fm = Ac * cos(2*pi*fc*t + phi_fm);

% PM
kp = pi/2;
s_pm = Ac * cos(2*pi*fc*t + kp * m_t);

%% --- Frequency Domain ---
N = length(t);
f = (-fs/2 : fs/N : fs/2 - fs/N);

S_am_f  = fftshift(fft(s_am, N)/N);
S_dsb_f = fftshift(fft(s_dsb, N)/N);
S_usb_f = fftshift(fft(s_usb, N)/N);
S_fm_f  = fftshift(fft(s_fm, N)/N);
S_pm_f  = fftshift(fft(s_pm, N)/N);

%% --- Plotting ---
figure('Name', 'All Modulations Comparison', 'Position', [50 50 1600 1000]);

% Time Domain Plots
subplot(5,2,1);
plot(t, s_am, 'm', 'LineWidth', 1.2); title('AM Signal'); 
xlabel('Time (s)'); ylabel('Amplitude'); grid on; xlim([0 0.25]);

subplot(5,2,3);
plot(t, s_dsb, 'Color', [0 0.6 0], 'LineWidth', 1.2); title('DSB-SC Signal');
xlabel('Time (s)'); ylabel('Amplitude'); grid on; xlim([0 0.25]);

subplot(5,2,5);
plot(t, s_usb, 'Color', [0.8 0.2 0], 'LineWidth', 1.2); title('SSB-USB Signal');
xlabel('Time (s)'); ylabel('Amplitude'); grid on; xlim([0 0.25]);

subplot(5,2,7);
plot(t, s_fm, 'Color', [0.6 0 0.8], 'LineWidth', 1.2); title('FM Signal');
xlabel('Time (s)'); ylabel('Amplitude'); grid on; xlim([0 0.25]);

subplot(5,2,9);
plot(t, s_pm, 'Color', [0.9 0.3 0], 'LineWidth', 1.2); title('PM Signal');
xlabel('Time (s)'); ylabel('Amplitude'); grid on; xlim([0 0.25]);

% Frequency Domain Plots
subplot(5,2,2);
plot(f, abs(S_am_f), 'm', 'LineWidth', 1.2); title('AM Spectrum');
xlabel('Frequency (Hz)'); ylabel('|S(f)|'); grid on; xlim([-120 120]);

subplot(5,2,4);
plot(f, abs(S_dsb_f), 'Color', [0 0.6 0], 'LineWidth', 1.2); title('DSB-SC Spectrum');
xlabel('Frequency (Hz)'); ylabel('|S(f)|'); grid on; xlim([-120 120]);

subplot(5,2,6);
plot(f, abs(S_usb_f), 'Color', [0.8 0.2 0], 'LineWidth', 1.2); title('SSB-USB Spectrum');
xlabel('Frequency (Hz)'); ylabel('|S(f)|'); grid on; xlim([-120 120]);

subplot(5,2,8);
plot(f, abs(S_fm_f), 'Color', [0.6 0 0.8], 'LineWidth', 1.2); title('FM Spectrum');
xlabel('Frequency (Hz)'); ylabel('|S(f)|'); grid on; xlim([-200 200]);

subplot(5,2,10);
plot(f, abs(S_pm_f), 'Color', [0.9 0.3 0], 'LineWidth', 1.2); title('PM Spectrum');
xlabel('Frequency (Hz)'); ylabel('|S(f)|'); grid on; xlim([-200 200]);

sgtitle('Analog Modulation Techniques: Complete Comparison', 'FontSize', 16, 'FontWeight', 'bold');

%% --- Save Figure ---
saveas(gcf, '../output/all_modulations_comparison.png');
fprintf('All modulations comparison complete. Figure saved.\n');
