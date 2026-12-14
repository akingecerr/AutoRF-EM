%% AutoRF-EM
% Automated RF Electromagnetic Design and Optimization Framework
%
% Main entry point of the project.
%
% Current version:
% MATLAB -> CST -> Automated Antenna -> EM Simulation -> S11 Extraction
%
% Author: Akın Geçer
% Project: AutoRF-EM

clear;
clc;
close all;

%% Add project directories to MATLAB path

projectRoot = fileparts(mfilename('fullpath'));
addpath(genpath(projectRoot));
rehash path;

fprintf('\n');
fprintf('Active setupSimulation file:\n');
disp(which('setupSimulation', '-all'));

fprintf('\n');
fprintf('Active simulationConfig file:\n');
disp(which('simulationConfig', '-all'));

fprintf('\n');

fprintf('\n');
fprintf('============================================================\n');
fprintf('                    AutoRF-EM Framework                     \n');
fprintf('============================================================\n');
fprintf('\n');

fprintf('[1/7] Project directories initialized.\n');

%% Load simulation configuration

config = simulationConfig();

fprintf('[2/7] Simulation configuration loaded.\n');

%% Display configuration

fprintf('\n');
fprintf('---------------- Simulation Configuration ----------------\n');

fprintf('Frequency        : %.3f GHz\n', config.frequency / 1e9);
fprintf('Frequency Start  : %.3f GHz\n', config.frequencyStart / 1e9);
fprintf('Frequency Stop   : %.3f GHz\n', config.frequencyStop / 1e9);

fprintf('Substrate        : %s\n', config.substrateMaterial);
fprintf('Substrate Er     : %.3f\n', config.substrateEpsilonR);
fprintf('Substrate Height : %.3f mm\n', config.substrateHeight * 1e3);

fprintf('Solver           : %s\n', config.solver);
fprintf('Simulation Name  : %s\n', config.projectName);

fprintf('-----------------------------------------------------------\n');
fprintf('\n');

%% Calculate antenna dimensions

antenna = calculatePatchDimensions(config);

fprintf('[3/7] Patch antenna dimensions calculated.\n');

fprintf('\n');
fprintf('---------------- Antenna Parameters -----------------------\n');

fprintf('Patch Width      : %.3f mm\n', antenna.patchWidth * 1e3);
fprintf('Patch Length     : %.3f mm\n', antenna.patchLength * 1e3);

fprintf('Ground Width     : %.3f mm\n', antenna.groundWidth * 1e3);
fprintf('Ground Length    : %.3f mm\n', antenna.groundLength * 1e3);

fprintf('Feed Position    : %.3f mm\n', antenna.feedPosition * 1e3);

fprintf('-----------------------------------------------------------\n');
fprintf('\n');

%% Start CST

fprintf('[4/7] Starting CST Studio Suite...\n');

cst = startCST(config);

fprintf('CST connection established.\n');

%% Create CST project

fprintf('[5/7] Creating CST project...\n');

[project, config] = createProject(cst, config);

fprintf('CST project created.\n');

%% Create antenna geometry

fprintf('[6/7] Creating antenna geometry...\n');

createAntenna(project, antenna, config);

fprintf('Antenna geometry created.\n');

%% Setup simulation

fprintf('[7/7] Configuring electromagnetic simulation...\n');

setupSimulation(project, antenna, config);

fprintf('Simulation configuration completed.\n');

%% Run CST simulation

fprintf('\n');
fprintf('============================================================\n');
fprintf('                 STARTING EM SIMULATION                     \n');
fprintf('============================================================\n');
fprintf('\n');

runSimulation(project, config);

fprintf('\n');
fprintf('CST solver execution completed.\n');

%% Extract S11

fprintf('\n');
fprintf('============================================================\n');
fprintf('                  EXTRACTING S-PARAMETERS                   \n');
fprintf('============================================================\n');
fprintf('\n');

results = exportResults(project, config);

fprintf('S-parameter extraction completed.\n');

%% Plot S11

plotS11(results, config);

fprintf('\n');
fprintf('============================================================\n');
fprintf('                     SIMULATION DONE                        \n');
fprintf('============================================================\n');

if results.hasInBandResonance
    fprintf('\nResonance Frequency : %.4f GHz\n', ...
        results.resonanceFrequency / 1e9);
else
    fprintf('\nResonance Frequency : not found in the simulated band\n');
end

fprintf('Minimum S11         : %.2f dB\n', ...
    results.minimumS11);

fprintf('\n');
