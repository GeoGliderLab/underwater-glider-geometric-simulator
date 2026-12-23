function root = setup_glider()
%SETUP_GLIDER Tell MATLAB where the project, its examples and its lessons are.
root = fileparts(mfilename('fullpath'));
addpath(root,fullfile(root,'third_party','modern_robotics'), ...
    fullfile(root,'examples'),fullfile(root,'tutorials'));
end
