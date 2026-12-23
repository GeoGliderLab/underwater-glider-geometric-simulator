%% Lesson 1. How does it sink and rise without a propeller?
% Read it next to the page 01-sink-and-rise.md.
% Run it one block at a time with Ctrl+Enter.
m = glider.model();
blue = [.145 .490 .878]; orange = [.957 .447 .188]; aqua = [0 .722 .580];

%% Step 1. Compare the weight of the glider with the water it pushes away
dry = sum(m.mass);                                       % hull, moving masses and piston
pushed = m.rho * m.volume;                               % water that would be there without the glider
syringe = m.rho * pi * m.water.radius^2 * m.water.stroke;
fprintf('The glider without water: %.3f kg\n', dry);
fprintf('The water it pushes away: %.3f kg\n', pushed);
fprintf('What fits in the syringe:  %.3f kg\n\n', syringe);
for full = [0 .5 1]
    difference = dry + full*syringe - pushed;
    if abs(difference) < .001, answer = "weighs the same as the water";
    elseif difference > 0, answer = sprintf("is %.3f kg heavier than the water", difference);
    else, answer = sprintf("is %.3f kg lighter than the water", -difference);
    end
    fprintf('Syringe %3.0f %% full: the glider %s\n', 100*full, answer);
end

%% Step 2. Let it go and see
c = glider.config();
c.waypoints(1,:) = 0;                                    % the moving mass stays where it is
c.T0(3,4) = -6;                                          % it starts 6 m deep
c.duration = 12;
fprintf('\nVertical speed after 12 seconds:\n');
names = ["empty" "half full" "full"];
drop = cell(1, 3);
for k = 1:3
    c.waypoints(3,:) = m.water.stroke * (3 - k)/2;       % position of the piston: 0 is full
    c.q0 = c.waypoints(:,1);
    drop{k} = glider.simulate(m, c);
    z = squeeze(drop{k}.T(3,4,:));
    fprintf('  %-10s %+.2f m/s\n', names(k), (z(end) - z(end-50)) / (50*drop{k}.step));
end

%% Step 3. What does it cost to push the water out?
depth = 8;
area = pi * m.water.radius^2;
force = m.rho * 9.8 * depth * area;
fprintf('\nAt %d m deep the water pushes the piston with %.0f N, like the weight of %.0f kg\n', ...
    depth, force, force/9.8);

%% Figure
f = figure('Name', 'lesson01_sink_and_rise', 'Position', [100 100 900 420]);
ax = axes(f); hold(ax, 'on');
colors = {aqua, orange, blue};
for k = 1:3
    plot(ax, drop{k}.t, -squeeze(drop{k}.T(3,4,:)), 'Color', colors{k}, 'LineWidth', 2);
end
set(ax, 'YDir', 'reverse', 'FontSize', 13); grid(ax, 'on'); box(ax, 'off');
xlabel(ax, 'Time (s)'); ylabel(ax, 'Depth (m)');
legend(ax, "syringe " + names, 'Location', 'northwest', 'Box', 'off');
title(ax, 'A third of a liter decides if it sinks or rises');
