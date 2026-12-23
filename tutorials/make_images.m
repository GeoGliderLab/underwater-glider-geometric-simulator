function make_images()
%MAKE_IMAGES Draw again the pictures used in the tutorial pages.
%   Runs both lessons and saves their figures in tutorials/images.
here = fileparts(mfilename('fullpath'));
visibility = get(groot, 'defaultFigureVisible');
restore = onCleanup(@() set(groot, 'defaultFigureVisible', visibility));
set(groot, 'defaultFigureVisible', 'off');
files = dir(fullfile(here, 'lesson*.m'));
for k = 1:numel(files)
    before = findall(groot, 'Type', 'figure');
    fprintf('\n===== %s =====\n', files(k).name);
    run_lesson(fullfile(here, files(k).name));
    figures = setdiff(findall(groot, 'Type', 'figure'), before);
    for f = figures(:)'
        if exist('theme', 'file'), theme(f, 'light'); end       % themes exist since R2025a
        exportgraphics(f, fullfile(here, 'images', [f.Name '.png']), ...
            'Resolution', 130, 'BackgroundColor', 'white');
        close(f);
    end
end
end

function run_lesson(file)
% Each lesson gets its own workspace, so they cannot see each other's variables.
run(file);
end
