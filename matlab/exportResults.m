function results = exportResults(mws, config)
% exportResults
%
% Extracts S11 from the CST result tree using ASCII export.
%
% Outputs:
%   results.frequency
%   results.s11
%   results.S11
%   results.minimumS11
%   results.resonanceFrequency
%   results.hasInBandResonance

fprintf('Extracting S11 from CST...\n');

%% =========================================================
% RESULT PATH
% ==========================================================

resultPath = config.s11ResultPath;

fprintf('Result path: %s\n', resultPath);

%% =========================================================
% SELECT RESULT
% ==========================================================

try
    invoke(mws, 'SelectTreeItem', resultPath);
    fprintf('S11 result selected in CST.\n');
catch ME
    error([ ...
        'Could not select CST S11 result.' newline ...
        'Path: ' resultPath newline newline ...
        'CST error:' newline ...
        ME.message]);
end

%% =========================================================
% EXPORT DIRECTORY
% ==========================================================

projectRoot = config.workingDirectory;

exportDirectory = fullfile( ...
    projectRoot, ...
    'results', ...
    'matlab_export');

if ~exist(exportDirectory, 'dir')
    mkdir(exportDirectory);
end

exportFile = fullfile( ...
    exportDirectory, ...
    'S11_export.txt');

if exist(exportFile, 'file')
    delete(exportFile);
end

fprintf('Temporary export file:\n%s\n', exportFile);

%% =========================================================
% ASCII EXPORT
% ==========================================================

try
    asciiExport = invoke(mws, 'ASCIIExport');

    invoke(asciiExport, 'Reset');
    invoke(asciiExport, 'FileName', exportFile);
    invoke(asciiExport, 'Execute');

    fprintf('CST ASCII export command executed.\n');

catch ME
    error([ ...
        'CST ASCII export failed.' newline newline ...
        'CST error:' newline ...
        ME.message]);
end

%% =========================================================
% WAIT FOR FILE
% ==========================================================

maxWait = 10;
elapsed = 0;

while ~exist(exportFile, 'file') && elapsed < maxWait
    pause(0.5);
    elapsed = elapsed + 0.5;
end

if ~exist(exportFile, 'file')
    error( ...
        'CST did not create the expected S11 export file.');
end

fprintf('S11 export file detected.\n');

%% =========================================================
% IMPORT DATA
% ==========================================================

try
    rawData = readmatrix(exportFile);
catch ME
    error([ ...
        'MATLAB could not read the CST S11 export file.' ...
        newline newline ...
        ME.message]);
end

rawData = rawData( ...
    all(isfinite(rawData), 2), :);

if isempty(rawData)
    error('The CST S11 export file contains no numerical data.');
end

fprintf( ...
    'Imported S11 data size: %d x %d\n', ...
    size(rawData, 1), ...
    size(rawData, 2));

%% =========================================================
% PARSE EXPORT
% ==========================================================

frequencyGHz = rawData(:, 1);

if size(rawData, 2) == 2

    % Frequency + S11 magnitude in dB
    s11dB = rawData(:, 2);

elseif size(rawData, 2) >= 3

    % Frequency + real + imaginary
    s11Complex = ...
        rawData(:, 2) + 1i * rawData(:, 3);

    s11dB = 20 * log10(abs(s11Complex));

else

    error('Unsupported CST S11 export format.');

end

%% =========================================================
% CLEAN DATA
% ==========================================================

valid = ...
    isfinite(frequencyGHz) & ...
    isfinite(s11dB);

frequencyGHz = frequencyGHz(valid);
s11dB = s11dB(valid);

if isempty(frequencyGHz)
    error('No valid S11 data remained after filtering.');
end

%% =========================================================
% FIND MINIMUM S11
% ==========================================================

[minimumS11, indexMin] = min(s11dB);

minimumFrequencyGHz = frequencyGHz(indexMin);

% A sweep-edge minimum is not a resonance: the response is still trending
% when the simulation stops.  Do not report it as an antenna resonance.
hasInBandResonance = ...
    indexMin > 1 && indexMin < numel(frequencyGHz);

if hasInBandResonance
    resonanceFrequencyGHz = minimumFrequencyGHz;
else
    resonanceFrequencyGHz = NaN;
end

%% =========================================================
% CREATE RESULT STRUCTURE
% ==========================================================

results = struct();

results.frequency = frequencyGHz;

results.s11 = s11dB;

% Matrix form:
% Column 1 -> Frequency [GHz]
% Column 2 -> S11 [dB]
results.S11 = [
    frequencyGHz, ...
    s11dB
];

results.minimumS11 = minimumS11;

results.minimumFrequency = minimumFrequencyGHz * 1e9;

results.hasInBandResonance = hasInBandResonance;

results.resonanceFrequency = ...
    resonanceFrequencyGHz * 1e9;

results.resultPath = resultPath;

results.exportFile = exportFile;

%% =========================================================
% DISPLAY
% ==========================================================

fprintf('\n');
fprintf('---------------------------------------------\n');
fprintf('S11 extraction successful.\n');
fprintf('---------------------------------------------\n');

fprintf( ...
    'Number of points : %d\n', ...
    numel(frequencyGHz));

fprintf( ...
    'Minimum S11      : %.3f dB\n', ...
    minimumS11);

if hasInBandResonance
    fprintf( ...
        'Resonance        : %.6f GHz\n', ...
        resonanceFrequencyGHz);
else
    fprintf([ ...
        'No in-band resonance: the minimum S11 occurs at the ' ...
        'simulation-band boundary (%.6f GHz).\n'], ...
        minimumFrequencyGHz);
end

fprintf('---------------------------------------------\n');

end
