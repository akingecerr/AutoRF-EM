function runSimulation(mws, config)
% runSimulation
%
% Starts the CST electromagnetic solver and waits until
% the simulation is completed.
%
% Inputs:
%   mws    - CST Microwave Studio project COM object
%   config - Simulation configuration structure
%
% The function:
%   1. Saves the CST project.
%   2. Rebuilds the model.
%   3. Starts the selected solver.
%   4. Waits for completion.
%   5. Reports the simulation status.

fprintf('\n');
fprintf('Starting CST electromagnetic simulation...\n');

%% =========================================================
% 1. SAVE PROJECT
% ==========================================================

fprintf('Saving CST project...\n');

try
    invoke(mws, 'Save');

    fprintf('CST project saved successfully.\n');

catch ME

    fprintf('Warning: CST project could not be saved automatically.\n');
    fprintf('MATLAB message: %s\n', ME.message);

end

%% =========================================================
% 2. REBUILD MODEL
% ==========================================================

fprintf('Rebuilding CST model...\n');

try

    invoke(mws, 'Rebuild');

    fprintf('Model rebuild completed.\n');

catch ME

    fprintf('Warning: Model rebuild command failed.\n');
    fprintf('MATLAB message: %s\n', ME.message);

end

%% =========================================================
% 3. GET SOLVER OBJECT
% ==========================================================

fprintf('Accessing CST solver...\n');

try

    solver = invoke(mws, 'Solver');

    fprintf('CST solver interface acquired successfully.\n');

catch ME

    error([ ...
        'Unable to access the CST solver interface.\n' ...
        'MATLAB message: %s'], ...
        ME.message);

end

%% =========================================================
% 4. START SOLVER
% ==========================================================

fprintf('\n');
fprintf('---------------------------------------------\n');
fprintf('Starting electromagnetic solver...\n');
fprintf('---------------------------------------------\n');

simulationStartTime = tic;

try

    invoke(solver, 'Start');

catch ME

    error([ ...
        'CST solver could not be started.\n' ...
        'MATLAB message: %s'], ...
        ME.message);

end

fprintf('Solver start command sent to CST.\n');

%% =========================================================
% 5. WAIT FOR SIMULATION
% ==========================================================

fprintf('Waiting for CST simulation to finish...\n');

%
% CST normally blocks during Solver.Start until the calculation
% has completed. Therefore, the execution continues after the
% solver has finished.
%

simulationTime = toc(simulationStartTime);

%% =========================================================
% 6. SIMULATION STATUS
% ==========================================================

fprintf('\n');
fprintf('---------------------------------------------\n');
fprintf('CST solver execution returned to MATLAB.\n');
fprintf('Elapsed time: %.2f seconds\n', simulationTime);
fprintf('---------------------------------------------\n');
end