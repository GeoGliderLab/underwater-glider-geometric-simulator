function make_gif()
%MAKE_GIF Draw the animation of the front page: two gliders, one difference.
%   Both fill and empty the syringe at the same time. Only the one on the
%   right turns its internal mass when it changes direction.
m = glider.model(); c = glider.config();
fixed = c; fixed.waypoints(1,:) = 0;
runs = {glider.simulate(m, fixed), glider.simulate(m, c)};
names = ["Only the syringe" "Syringe and turning mass"];
f = figure('Position', [80 80 640 600], 'Color', 'w', 'Visible', 'off');
if exist('theme', 'file'), theme(f, 'light'); end
for k = 1:2
    ax(k) = axes(f, 'Position', [.10 + .47*(k-1) .10 .40 .82]); %#ok<AGROW>
    hold(ax(k), 'on'); grid(ax(k), 'on'); axis(ax(k), 'equal');
    xlim(ax(k), [-.7 1.9]); ylim(ax(k), [-9 -3]);
    yticks(ax(k), -9:-3); yticklabels(ax(k), string(9:-1:3));
    title(ax(k), names(k), 'FontSize', 13); xlabel(ax(k), 'Distance (m)');
    path(k) = plot(ax(k), NaN, NaN, 'Color', [.145 .490 .878], 'LineWidth', 2); %#ok<AGROW>
    picture{k} = side_view(ax(k), runs{k}.T(:,:,1), runs{k}.q(:,1), m, 2.5); %#ok<AGROW>
end
ylabel(ax(1), 'Depth (m)');
file = fullfile(fileparts(mfilename('fullpath')), 'images', 'two_gliders.gif');
frames = round(linspace(1, numel(runs{1}.t), 81));
for n = 1:numel(frames)
    j = frames(n);
    for k = 1:2
        p = squeeze(runs{k}.T(1:3,4,1:j));
        set(path(k), 'XData', -p(1,:), 'YData', p(3,:));
        picture{k} = side_view(ax(k), runs{k}.T(:,:,j), runs{k}.q(:,j), m, 2.5, picture{k});
    end
    drawnow;
    [frame, colors] = rgb2ind(print(f, '-RGBImage', '-r96'), 32, 'nodither');
    if n == 1, imwrite(frame, colors, file, 'LoopCount', Inf, 'DelayTime', .5);
    else, imwrite(frame, colors, file, 'WriteMode', 'append', 'DelayTime', .08 + 2*(n == numel(frames))); end
end
close(f);
end
