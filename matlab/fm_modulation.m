%% ========================================================================
%  FM Modulation (Frequency Modulation)
%  Author: Mohamed Alaa
%  GitHub: https://github.com/MohamedAlaaCommAI
%  Description: Demonstrates Frequency Modulation with varying modulation
%               indices and shows time-domain & frequency-domain views
%% ========================================================================

clear; clc; close all;

%% --- Parameters ---
fm  = 5;            % Message signal frequency (Hz)
fc  = 50;           % Carrier frequency (Hz)
Am  = 1;            % Message amplitude
Ac  = 1;            % Carrier amplitude
kf  = 30;           % Frequency deviation constant (Hz/V)
fs  = 2000;         % Sampling frequency (Hz)
t   = 0:1/fs:0.5;   % Time vector (0.5 seconds)

%% --- Signal Generation ---
% Message signal
m_t = Am * cos(2*pi*fm*t);

% Carrier signal
c_t = Ac * cos(2*pi*fc*t);

% FM Modulated signal: s(t) = Ac * cos(2*pi*fc*t + 2*pi*kf*integral(m(t)))
% Using cumtrapz for numerical integration
phi_t = 2*pi*kf * cumtrapz(t, m_t);
s_fm = Ac * cos(2*pi*fc*t + phi_t);

% Calculate modulation index
beta = kf * Am / fm;  % Modulation index

% Instantaneous frequency
f_inst = fc + kf * m_t;  % Instantaneous frequency

%% --- Frequency Domain ---
N = length(t);
f = (-fs/2 : fs/N : fs/2 - fs/N);

M_f = fftshift(fft(m_t, N)/N);
S_fm_f = fftshift(fft(s_fm, N)/N);

%% --- Varying Modulation Index ---
kf_vals = [10, 30, 60];
beta_vals = kf_vals * Am / fm;

s_fm_arr = zeros(length(kf_vals), length(t));
for i = 1:length(kf_vals)
    phi = 2*pi*kf_vals(i) * cumtrapz(t, m_t);
    s_fm_arr(i,:) = Ac * cos(2*pi*fc*t + phi);
end

%% --- Plotting ---
figure('Name', 'FM Modulation', 'Position', [100 100 1200 900]);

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

% Time Domain - FM Signal
subplot(3,2,3);
plot(t, s_fm, 'Color', [0.6 0 0.8], 'LineWidth', 1.5);
title(sprintf('FM Modulated Signal (\\beta = %.1f)', beta));
xlabel('Time (s)');
ylabel('Amplitude');
grid on;
xlim([0 0.3]);

% Instantaneous Frequency
subplot(3,2,4);
plot(t, f_inst, 'Color', [0.8 0.4 0], 'LineWidth', 1.5);
title('Instantaneous Frequency');
xlabel('Time (s)');
ylabel('Frequency (Hz)');
grid on;
xlim([0 0.3]);

% Frequency Domain - FM Signal
subplot(3,2,5);
plot(f, abs(S_fm_f), 'Color', [0.6 0 0.8], 'LineWidth', 1.5);
title(sprintf('FM Spectrum (\\beta = %.1f)', beta));
xlabel('Frequency (Hz)');
ylabel('|S_{FM}(f)|');
grid on;
xlim([-150 150]);

% Varying Beta Comparison
subplot(3,2,6);
colors = {[0 0.5 0.8], [0.8 0.2 0], [0.6 0 0.8]};
for i = 1:length(kf_vals)
    plot(t, s_fm_arr(i,:), 'Color', colors{i}, 'LineWidth', 1.2);
    hold on;
end
title('FM with Varying \beta');
xlabel('Time (s)');
ylabel('Amplitude');
legend(sprintf('\\beta = %.1f', beta_vals(1)), ...
       sprintf('\\beta = %.1f', beta_vals(2)), ...
       sprintf('\\beta = %.1f', beta_vals(3)));
grid on;
xlim([0 0.2]);

sgtitle('FM Modulation (Frequency Modulation)', 'FontSize', 15, 'FontWeight', 'bold');

%% --- Save Figure ---
saveas(gcf, '../output/fm_modulation_output.png');
fprintf('FM Modulation complete. Figure saved.\n');
fprintf('Modulation index beta = %.2f\n', beta);
fprintf('Frequency deviation = %.2f Hz\n', kf*Am);
fprintf('Carson Bandwidth = %.2f Hz\n', 2*(kf*Am + fm));
