% Run the discrete SIR model for 150 days with given parameters.

clear;
clc;

% Parameters from the prompt
a = 1/3;
b = 0.6;
T = 1;           % 1 day time step
num_steps = 150; % simulate 150 days

% Initial conditions (fractions of population)
s0 = 7899990 / 7900000;
i0 = 10 / 7900000;
r0 = 0;

% Preallocate history arrays (include day 0)
s = zeros(num_steps + 1, 1);
i = zeros(num_steps + 1, 1);
r = zeros(num_steps + 1, 1);
t = (0:num_steps).';

s(1) = s0;
i(1) = i0;
r(1) = r0;

% Main loop: rollout single-step update
for k = 2:num_steps + 1
    [s(k), i(k), r(k)] = sir_step(s(k - 1), i(k - 1), r(k - 1), a, b, T);
end

% Print final values
fprintf('After %d days:\n', num_steps);
fprintf('s = %.10f\n', s(end));
fprintf('i = %.10f\n', i(end));
fprintf('r = %.10f\n', r(end));
fprintf('s + i + r = %.10f\n', s(end) + i(end) + r(end));

% Optional quick plot
figure;
plot(t, s, 'b-', 'LineWidth', 1.5); hold on;
plot(t, i, 'r-', 'LineWidth', 1.5);
plot(t, r, 'g-', 'LineWidth', 1.5);
grid on;
xlabel('Day');
ylabel('Fraction of population');
legend('s (susceptible)', 'i (infected)', 'r (removed)', 'Location', 'best');
title('Discrete SIR Simulation');

% Save figure to output folder with config-based filename
output_dir = fullfile(pwd, 'output');
if ~exist(output_dir, 'dir')
    mkdir(output_dir);
end

a_str = strrep(sprintf('%.6g', a), '.', 'p');
b_str = strrep(sprintf('%.6g', b), '.', 'p');
fig_name = sprintf('sir_a%s_b%s_n%d.png', a_str, b_str, num_steps);
saveas(gcf, fullfile(output_dir, fig_name));
