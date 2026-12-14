function cst = startCST(config)
% startCST
%
% Starts CST Studio Suite and creates a COM automation connection.
%
% This function uses the CST automation interface available through
% Windows COM/ActiveX.
%
% IMPORTANT:
% CST Studio Suite must be installed on the local Windows machine.

fprintf('Connecting to CST Studio Suite...\n');

try

    cst = actxserver('CSTStudio.Application');

catch ME

    error([ ...
        '\nUnable to connect to CST Studio Suite.\n' ...
        'Make sure CST Studio Suite is installed correctly.\n\n' ...
        'Original MATLAB error:\n%s\n'], ...
        ME.message);

end

fprintf('CST COM interface connected successfully.\n');

end