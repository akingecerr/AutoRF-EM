function antenna = calculatePatchDimensions(config)
% calculatePatchDimensions
%
% Calculates the initial dimensions of a rectangular microstrip
% patch antenna using standard transmission-line equations.
%
% Reference frequency:
% config.frequency
%
% Output:
% antenna.patchWidth
% antenna.patchLength
% antenna.groundWidth
% antenna.groundLength
% antenna.feedPosition

f0 = config.frequency;

c = 299792458;

er = config.substrateEpsilonR;

h = config.substrateHeight;

%% Patch width

patchWidth = ...
    c / (2 * f0) * ...
    sqrt(2 / (er + 1));

%% Effective dielectric constant

effectiveEpsilon = ...
    (er + 1) / 2 + ...
    (er - 1) / 2 * ...
    (1 + 12 * h / patchWidth)^(-0.5);

%% Effective patch length

effectiveLength = ...
    c / ...
    (2 * f0 * sqrt(effectiveEpsilon));

%% Length extension

deltaLength = ...
    0.412 * h * ...
    ((effectiveEpsilon + 0.3) * ...
    (patchWidth / h + 0.264)) / ...
    ((effectiveEpsilon - 0.258) * ...
    (patchWidth / h + 0.8));

%% Physical patch length

patchLength = ...
    effectiveLength - 2 * deltaLength;

%% Ground plane

groundWidth = ...
    patchWidth + 2 * config.groundMargin;

groundLength = ...
    patchLength + 2 * config.groundMargin;

%% Feed position

% The inset position is a matching parameter supplied by the design
% configuration.  Keep it with the calculated geometry so the geometry
% generator has one consistent antenna description to consume.
feedPosition = config.insetDepth;

%% Store results

antenna.patchWidth = patchWidth;

antenna.patchLength = patchLength;

antenna.groundWidth = groundWidth;

antenna.groundLength = groundLength;

antenna.feedPosition = feedPosition;

antenna.effectiveEpsilon = effectiveEpsilon;

antenna.deltaLength = deltaLength;

end
