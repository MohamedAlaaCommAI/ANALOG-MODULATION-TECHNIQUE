%% ========================================================================
%  PM Modulation (Phase Modulation)
%  Author: Mohamed Alaa
%  GitHub: https://github.com/MohamedAlaaCommAI
%  Description: Demonstrates Phase Modulation where the phase of the
%               carrier varies proportionally with the message signal
%% ========================================================================

clear; clc; close all;

%% --- Parameters ---
fm  = 5;            % Message signal frequency (Hz)
fc  = 50;           % Carrier frequency (Hz)
Am  = 1;            % Message amplitude
Ac  = 1;            % Carrier amplitude
kp  = pi/2;         % Phase deviation constant (rad/V)
fs  = 2000;         % Sampling frequency (Hz)
t   = 0:1/fs:0.5;   % Time vector (0.5 seconds)

%% --- Signal Generation ---
% Message signal
m_t = Am * cos(2*pi*fm*t);

% Carrier signal
c_t = Ac * cos(2*pi*fc*t);

% PM Modulated signal: s(t) = Ac * cos(2*pi*fc*t + kp * m(t))
s_pm = Ac * cos(2*pi*fc*t + kp * m_t);

% Modulation index for PM
beta_pm = kp * Am;  % Peak phase deviation

% Instantaneous frequency of PM signal
f_inst_pm = fc + (kp/(2*pi)) * diff(m_t) * fs;  % f_i = fc + (kp/2pi) * dm/dt
f_inst_pm = [f_inst_pm(1), f_inst_pm];  % Match length

%% --- Frequency Domain ---
N = length(t);
f = (-fs/2 : fs/N : fs/2 - fs/N);

M_f = fftshift(fft(m_t, N)/N);
S_pm_f = fftshift(fft(s_pm, N)/N);

%% --- Varying Phase Deviation ---
kp_vals = [pi/6, pi/2, pi];
beta_pm_vals = kp_vals * Am;

s_pm_arr = zeros(length(kp_vals), length(t));
for i = 1:length(kp_vals)
    s_pm_arr(i,:) = Ac * cos(2*pi*fc*t + kp_vals(i) * m_t);
end

%% --- FM vs PM Comparison ---
kf_fm = 30;  % FM frequency deviation constant
phi_fm = 2*pi*kf_fm * cumtrapz(t, m_t);
s_fm_compare = Ac * cos(2*pi*fc*t + phi_fm);

%% --- Plotting ---
figure('Name', 'PM Modulation', 'Position', [100 100 1200 900]);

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

% Time Domain - PM Signal
subplot(3,2,3);
plot(t, s_pm, 'Color', [0.9 0.3 0], 'LineWidth', 1.5);
title(sprintf('PM Modulated Signal (\\beta_{PM} = %.2f rad)', beta_pm));
xlabel('Time (s)');
ylabel('Amplitude');
grid on;
xlim([0 0.3]);

% Instantaneous Phase
subplot(3,2,4);
plot(t, kp * m_t, 'Color', [0.2 0.6 0.2], 'LineWidth', 1.5);
title('Phase Deviation \Delta\phi(t) = k_p \cdot m(t)');
xlabel('Time (s)');
ylabel('Phase (rad)');
grid on;
xlim([0 0.3]);

% Frequency Domain - PM Signal
subplot(3,2,5);
plot(f, abs(S_pm_f), 'Color', [0.9 0.3 0], 'LineWidth', 1.5);
title(sprintf('PM Spectrum (\\beta_{PM} = %.2f)', beta_pm));
xlabel('Frequency (Hz)');
ylabel('|S_{PM}(f)|');
grid on;
xlim([-150 150]);

% Varying Beta Comparison
subplot(3,2,6);
colors = {[0 0.6 0.2], [0.9 0.3 0], [0.6 0 0.6]};
for i = 1:length(kp_vals)
    plot(t, s_pm_arr(i,:), 'Color', colors{i}, 'LineWidth', 1.2);
    hold on;
end
title('PM with Varying k_p');
xlabel('Time (s)');
ylabel('Amplitude');
legend(sprintf('k_p = \\pi/6 (\\beta=%.2f)', beta_pm_vals(1)), ...
       sprintf('k_p = \\pi/2 (\\beta=%.2f)', beta_pm_vals(2)), ...
       sprintf('k_p = \\pi (\\beta=%.2f)', beta_pm_vals(3)));
grid on;
xlim([0 0.2]);

sgtitle('PM Modulation (Phase Modulation)', 'FontSize', 15, 'FontWeight', 'bold');

%% --- Save Figure ---
saveas(gcf, '../output/pm_modulation_output.png');
fprintf('PM Modulation complete. Figure saved.\n');
fprintf('Phase deviation constant kp = %.4f rad/V\n', kp);
fprintf('Peak phase deviation beta = %.4f rad\n', beta_pm);
