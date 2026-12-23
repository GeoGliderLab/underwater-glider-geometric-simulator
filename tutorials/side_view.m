function h = side_view(ax, T, q, m, scale, h)
%SIDE_VIEW Draw the glider seen from the side: hull, wing, moving mass and syringe.
%   The horizontal axis is the distance traveled (towards -x) and the vertical
%   one is the height. "scale" draws the glider larger than it is.
k = glider.kinematics(q, zeros(9,1), m);
r = m.radius; l = m.length/2; w = m.water.radius; chord = m.visual.wing_chord/2;
surface = m.water.tip(3) + m.water.stroke - q(3);               % where the piston is
outline = place([-r r r -r; -l -l l l]);
water = place([-w w w -w; m.water.tip(3) m.water.tip(3) surface surface]);
wing = place([0 0; -chord chord] + [0; .06]);
mass = place(k.T([1 3],4,3));
if nargin < 6 || isempty(h)
    hold(ax, 'on');
    h.hull = patch(ax, outline(1,:), outline(2,:), [.86 .92 .97], 'EdgeColor', [.2 .2 .2], 'LineWidth', 1.5);
    h.water = patch(ax, water(1,:), water(2,:), [.145 .490 .878], 'EdgeColor', 'none');
    h.wing = plot(ax, wing(1,:), wing(2,:), 'Color', [.2 .2 .2], 'LineWidth', 4);
    h.mass = plot(ax, mass(1), mass(2), 'o', 'MarkerFaceColor', [.957 .447 .188], ...
        'MarkerEdgeColor', 'none', 'MarkerSize', 5 + 2.2*scale);
else
    set(h.hull, 'XData', outline(1,:), 'YData', outline(2,:));
    set(h.water, 'XData', water(1,:), 'YData', water(2,:));
    set(h.wing, 'XData', wing(1,:), 'YData', wing(2,:));
    set(h.mass, 'XData', mass(1), 'YData', mass(2));
end

    function p = place(xz)
        % From the glider to the picture
        p = T(1:3,1:3) * [xz(1,:); zeros(1, size(xz,2)); xz(2,:)] * scale + T(1:3,4);
        p = [-p(1,:); p(3,:)];
    end
end
