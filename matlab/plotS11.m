function plotS11(results, config)
% plotS11
%
% Plots the CST S11 result and reports the strongest
% resonance-like minimum inside the simulation band.

fprintf('\n');
fprintf('---------------------------------------------\n');
fprintf('Plotting S11...\n');
fprintf('---------------------------------------------\n');

%% =========================================================
% READ DATA
% ==========================================================

if ~isfield(results, 'frequency')
    error('results.frequency was not found.');
end

if ~isfield(results, 's11')
    error('results.s11 was not found.');
end

frequencyGHz = results.frequency(:);
s11dB = results.s11(:);

%% =========================================================
% VALIDATE DATA
% ==========================================================

if numel(frequencyGHz) ~= numel(s11dB)
    error('Frequency and S11 arrays have different lengths.');
end

valid = ...
    isfinite(frequencyGHz) & ...
    isfinite(s11dB);

frequencyGHz = frequencyGHz(valid);
s11dB = s11dB(valid);

if isempty(frequencyGHz)
    error('No finite S11 data is available to plot.');
end

%% =========================================================
% FIND MINIMUM
% ==========================================================

[minS11, indexMin] = min(s11dB);

resonanceGHz = frequencyGHz(indexMin);

isInBandMinimum = ...
    indexMin > 1 && indexMin < numel(frequencyGHz);

%% =========================================================
% CREATE FIGURE
% ==========================================================

figure( ...
    'Name', 'AutoRF-EM Patch Antenna - S11', ...
    'Color', 'w');

plot( ...
    frequencyGHz, ...
    s11dB, ...
    'LineWidth', 2);

grid on;
grid minor;

xlabel('Frequency / GHz');
ylabel('S_{11} / dB');

title('AutoRF-EM Patch Antenna - S_{11}');

xlim([ ...
    config.frequencyStart / 1e9, ...
    config.frequencyStop / 1e9]);

%% =========================================================
% -10 dB REFERENCE
% ==========================================================

hold on;

yline( ...
    -10, ...
    '--', ...
    '-10 dB');

if isInBandMinimum
    plot( ...
        resonanceGHz, ...
        minS11, ...
        'o', ...
        'MarkerSize', 8, ...
        'LineWidth', 2);

    text( ...
        resonanceGHz, ...
        minS11, ...
        sprintf( ...
            '  %.4f GHz, %.2f dB', ...
            resonanceGHz, ...
            minS11), ...
        'VerticalAlignment', 'bottom');
end

hold off;

%% =========================================================
% REPORT
% ==========================================================

fprintf('\n');
fprintf('Minimum S11      : %.3f dB\n', minS11);
fprintf('Minimum location : %.6f GHz\n', resonanceGHz);

if ~isInBandMinimum

    warning([ ...
        'No in-band S11 minimum was found. The sweep ends while S11 is ' ...
        'still decreasing, so this point is not a resonance.']);

elseif minS11 > -10

    warning([ ...
        'No -10 dB resonance was found in the simulated band. ' ...
        'The current antenna is not properly matched.']);

end

fprintf('---------------------------------------------\n');

end
