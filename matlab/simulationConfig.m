function config = simulationConfig()
% simulationConfig
%
% Global configuration for AutoRF-EM.
%
% This configuration structure is shared by all modules:
%   - Antenna dimension calculation
%   - CST project creation
%   - CST geometry generation
%   - CST simulation setup
%   - CST solver execution
%   - S-parameter extraction
%   - Result visualization
%
% Author: Akin Gecer
% Project: AutoRF-EM

%% =========================================================
% GENERAL
% ==========================================================

config.projectName = 'AutoRFEM_PatchAntenna';

%% =========================================================
% PROJECT DIRECTORIES
% ==========================================================

% Root directory of the AutoRF-EM MATLAB project.
config.workingDirectory = fileparts(mfilename('fullpath'));

% Folder used for simulation outputs.
config.resultsFolder = 'results';

% Full path to the results directory.
config.resultsDirectory = fullfile( ...
    config.workingDirectory, ...
    config.resultsFolder);

% Full path to the CST project.
config.projectFile = fullfile( ...
    config.resultsDirectory, ...
    [config.projectName '.cst']);

%% =========================================================
% FREQUENCY
% ==========================================================

% Target antenna frequency.
config.frequency = 2.45e9;

% CST simulation frequency range.
config.frequencyStart = 2.0e9;
config.frequencyStop = 3.0e9;

% Field monitor frequency.
config.monitorFrequency = 2.45e9;

%% =========================================================
% SUBSTRATE
% ==========================================================

% Project-local material name. It is explicitly created in createAntenna.
config.substrateMaterial = 'AutoRF_RogersRTDuroid5880';

config.substrateEpsilonR = 2.2;

config.substrateHeight = 1.575e-3;

% Rogers RT/duroid 5880 data-sheet value at 10 GHz.
config.substrateLossTangent = 9e-4;
config.substrateLossTangentFrequency = 10.0e9;

%% =========================================================
% CONDUCTOR
% ==========================================================

% Use the exact CST material-library name.
config.conductorMaterial = 'Copper (annealed)';

config.conductorThickness = 35e-6;

%% =========================================================
% FEED
% ==========================================================

config.feedWidth = 4.8e-3;

%% =========================================================
% GROUND PLANE
% ==========================================================

% Ground-plane extension on each side of the patch.
config.groundMargin = 6.0e-3;

%% =========================================================
% PORT
% ==========================================================

config.portNumber = 1;

% Place the discrete port just inside the feed-line end, rather than on a
% model boundary.  The port plane can be de-embedded in CST when needed.
config.portInset = 1.0e-3;

%% =========================================================
% BOUNDARY CONDITIONS
% ==========================================================

config.openSpaceFactor = 0.5;

config.boundaryReferenceFrequency = 2.45e9;

%% =========================================================
% SOLVER
% ==========================================================

config.solver = 'Time Domain';

%% =========================================================
% RESULT EXTRACTION
% ==========================================================

% CST result tree path for S11.
config.s11ResultPath = ...
    '1D Results\S-Parameters\S1,1';

% Expected S-parameter.
config.sParameter = 'S1,1';

%% =========================================================
% INSET FEED
% ==========================================================

config.insetDepth = 10.118e-3;

config.insetGap = 1.0e-3;
end
