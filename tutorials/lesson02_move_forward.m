%% Lesson 2. How does it move forward?
% Read it next to the page 02-move-forward.md.
% Run it one block at a time with Ctrl+Enter.
m = glider.model();
c = glider.config();                                     % sink, rise, sink, rise: 80 seconds
blue = [.145 .490 .878]; orange = [.957 .447 .188]; aqua = [0 .722 .580];
forward = @(run) -squeeze(run.T(1,4,:));                 % distance traveled, in meters
leaning = @(run, k) acosd(run.T(3,3,k));                 % angle between the glider and the vertical

%% Step 1. Only the syringe
fixed = c;
fixed.waypoints(1,:) = 0;                                % the mass never turns
only_syringe = glider.simulate(m, fixed);

%% Step 2. The mass gives half a turn each time that the glider changes direction
both = glider.simulate(m, c);

%% Step 3. The same without the push of the wings
no_wings = m;
no_wings.hydro.lift = 0;
without = glider.simulate(no_wings, c);

%% Step 4. Compare
runs = {only_syringe, both, without};
names = ["only the syringe", "syringe and turning mass", "the same, wings that do not push"];
moments = [16 36 56 76];                                 % the end of each part
fprintf('Distance traveled (m) after      %s\n', sprintf('%6d s', moments));
for k = 1:3
    x = forward(runs{k});
    fprintf('%-32s %s\n', names(k), sprintf('%7.2f ', round(x(round(moments/both.step) + 1), 2) + 0));
end
fprintf('\nAll of them go between %.1f and %.1f m deep\n', ...
    min(-both.T(3,4,:)), max(-both.T(3,4,:)));
fprintf('The glider leans %.0f degrees when it sinks and %.0f when it rises\n', ...
    leaning(both, round(14/both.step)), leaning(both, round(34/both.step)));

%% Step 5. Lean more or less
fprintf('\nMoving the mass away from the center:\n');
for slide = [0 .02 .04]
    d = c; d.waypoints(2,:) = slide; d.q0 = d.waypoints(:,1);
    run = glider.simulate(m, d);
    x = forward(run);
    fprintf('  %2.0f mm: leans %.0f degrees and travels %.2f m\n', 1000*slide, leaning(run, round(14/run.step)), x(end));
end

%% Figure: which way does it slide?
f = figure('Name', 'lesson02_leaning', 'Position', [100 100 900 400]);
t = tiledlayout(f, 1, 2, 'TileSpacing', 'compact');
titles = ["Sinking, with the mass on the left" "Rising, with the mass on the right"];
for k = 1:2
    ax = nexttile(t);
    j = round((14 + 20*(k-1))/both.step) + 1;
    T = both.T(:,:,j); T(1:3,4) = 0;
    side_view(ax, T, both.q(:,j), m, 1);
    way = [1; 1 - 2*(k == 1)] .* [.10; .13];             % to the right, and down or up
    quiver(ax, .20, 0, way(1), way(2), 0, 'Color', [.2 .2 .2], 'LineWidth', 2.5, 'MaxHeadSize', .6);
    axis(ax, 'equal', 'off'); xlim(ax, [-.25 .36]); ylim(ax, [-.2 .2]);
    title(ax, titles(k), 'FontSize', 13, 'Visible', 'on');
end

%% Figure: distance traveled
f = figure('Name', 'lesson02_distance', 'Position', [100 100 900 420]);
ax = axes(f); hold(ax, 'on');
colors = {orange, blue, aqua};
for k = [2 1 3]
    plot(ax, runs{k}.t, forward(runs{k}), 'Color', colors{k}, 'LineWidth', 2);
end
grid(ax, 'on'); box(ax, 'off'); set(ax, 'FontSize', 13);
xlabel(ax, 'Time (s)'); ylabel(ax, 'Distance traveled (m)');
legend(ax, names([2 1 3]), 'Location', 'northwest', 'Box', 'off');
