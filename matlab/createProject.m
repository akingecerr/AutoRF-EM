function [cstProject, config] = createProject(cst, config)
% createProject
%
% Creates a new CST Microwave Studio project.
%
% Input:
%   cst    - CST Studio Suite application COM object
%   config - AutoRF-EM configuration structure
%
% Output:
%   cstProject - CST Microwave Studio project COM object
%   config     - Configuration updated with the actual saved project path

fprintf('Creating new CST Microwave Studio project...\n');

%% Create a new Microwave Studio project

try

    cstProject = invoke(cst, 'NewMWS');

catch ME

    error([ ...
        '\nFailed to create a new CST Microwave Studio project.\n\n' ...
        'MATLAB error:\n%s\n'], ...
        ME.message);

end

fprintf('CST Microwave Studio project created successfully.\n');

%% Set units before any geometry is created

unitsCommand = [ ...
    'With Units' newline ...
    '.Geometry "mm"' newline ...
    '.Frequency "GHz"' newline ...
    '.Time "ns"' newline ...
    '.Voltage "V"' newline ...
    '.Current "A"' newline ...
    '.Resistance "Ohm"' newline ...
    '.Conductance "Siemens"' newline ...
    '.Capacitance "PikoF"' newline ...
    '.Inductance "NanoH"' newline ...
    '.TemperatureUnit "Kelvin"' newline ...
    'End With'];

invoke(cstProject, 'AddToHistory', 'Set project units', unitsCommand);

%% Save the new project to its configured location

projectPath = config.projectFile;
projectDirectory = fileparts(projectPath);

if ~exist(projectDirectory, 'dir')
    mkdir(projectDirectory);
end

% CST cannot save over a project that remains open in another CST document.
% Preserve the existing project and create a unique file for this run
% instead of deleting or overwriting simulation data.
if exist(projectPath, 'file')
    [projectDirectory, projectBaseName, projectExtension] = ...
        fileparts(projectPath);
    timeStamp = char(datetime('now', 'Format', 'yyyyMMdd_HHmmss'));
    projectPath = fullfile( ...
        projectDirectory, ...
        [projectBaseName '_' timeStamp projectExtension]);

    fprintf([ ...
        'Existing CST project retained. This run will be saved as:\n%s\n'], ...
        projectPath);
end

try
    % The second argument tells CST to save the project without results.
    invoke(cstProject, 'SaveAs', projectPath, 'True');
catch ME
    error([ ...
        'Failed to save the new CST project to:' newline '%s' newline ...
        'MATLAB error:' newline '%s'], projectPath, ME.message);
end

fprintf('CST project saved to:\n%s\n', projectPath);

fprintf('Project units configured before geometry creation.\n');

config.projectFile = projectPath;

end
