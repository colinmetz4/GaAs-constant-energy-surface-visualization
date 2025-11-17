% Visualization of (210) Miller Indices Plane in 3D Atomic Lattice
clear; clc; close all;

% Miller indices
h = 2; k = 1; l = 0;

% Create figure
figure('Color', 'w', 'Position', [100, 100, 900, 700]);
hold on; grid on; axis equal;

% Define lattice parameters (cubic lattice)
a = 1; % lattice constant
n_cells = 3; % number of unit cells in each direction

% Generate atomic positions for a simple cubic lattice
[X, Y, Z] = meshgrid(0:a:n_cells*a, 0:a:n_cells*a, 0:a:n_cells*a);
atoms_x = X(:);
atoms_y = Y(:);
atoms_z = Z(:);

% Plot atoms
scatter3(atoms_x, atoms_y, atoms_z, 100, 'b', 'filled', 'MarkerFaceAlpha', 0.6);

% Calculate intercepts for the Miller plane (210)
% The plane equation is: h*x/a + k*y/a + l*z/a = 1
% For (210): 2*x/a + 1*y/a + 0*z/a = 1
% Intercepts: x = a/h, y = a/k, z = a/l (if l≠0, else z = ∞)

if h ~= 0
    x_intercept = a/h;
else
    x_intercept = inf;
end

if k ~= 0
    y_intercept = a/k;
else
    y_intercept = inf;
end

if l ~= 0
    z_intercept = a/l;
else
    z_intercept = inf;
end

% Create the Miller plane
% For (210): 2x + y = 1, extends infinitely in z direction
[Y_plane, Z_plane] = meshgrid(-0.5:0.1:n_cells*a+0.5, -0.5:0.1:n_cells*a+0.5);
X_plane = (1 - k*Y_plane/a) / (h/a);

% Clip the plane to visible region
valid_idx = X_plane >= -0.5 & X_plane <= n_cells*a + 0.5;
X_plane(~valid_idx) = NaN;

% Plot the Miller plane
surf(X_plane, Y_plane, Z_plane, 'FaceColor', 'r', 'FaceAlpha', 0.3, ...
     'EdgeColor', 'none');

% Draw unit cell edges
cell_corners = [0 0 0; a 0 0; a a 0; 0 a 0; 0 0 a; a 0 a; a a a; 0 a a];
edges = [1 2; 2 3; 3 4; 4 1; 5 6; 6 7; 7 8; 8 5; 1 5; 2 6; 3 7; 4 8];
for i = 1:size(edges, 1)
    plot3(cell_corners(edges(i,:), 1), cell_corners(edges(i,:), 2), ...
          cell_corners(edges(i,:), 3), 'k-', 'LineWidth', 1.5);
end

% Draw intercept points
if isfinite(x_intercept) && x_intercept > 0
    plot3(x_intercept, 0, 0, 'ro', 'MarkerSize', 12, 'LineWidth', 3);
    text(x_intercept, 0, -0.3, sprintf('(%g,0,0)', x_intercept), 'FontSize', 12);
end
if isfinite(y_intercept) && y_intercept > 0
    plot3(0, y_intercept, 0, 'go', 'MarkerSize', 12, 'LineWidth', 3);
    text(0, y_intercept, -0.3, sprintf('(0,%g,0)', y_intercept), 'FontSize', 12);
end
if isfinite(z_intercept) && z_intercept > 0
    plot3(0, 0, z_intercept, 'mo', 'MarkerSize', 12, 'LineWidth', 3);
    text(0, 0, z_intercept+0.3, sprintf('(0,0,%g)', z_intercept), 'FontSize', 12);
end

% Draw coordinate axes
quiver3(0, 0, 0, n_cells*a*1.2, 0, 0, 'r', 'LineWidth', 2, 'MaxHeadSize', 0.5);
quiver3(0, 0, 0, 0, n_cells*a*1.2, 0, 'g', 'LineWidth', 2, 'MaxHeadSize', 0.5);
quiver3(0, 0, 0, 0, 0, n_cells*a*1.2, 'b', 'LineWidth', 2, 'MaxHeadSize', 0.5);
text(n_cells*a*1.3, 0, 0, 'X', 'FontSize', 14, 'FontWeight', 'bold');
text(0, n_cells*a*1.3, 0, 'Y', 'FontSize', 14, 'FontWeight', 'bold');
text(0, 0, n_cells*a*1.3, 'Z', 'FontSize', 14, 'FontWeight', 'bold');

% Labels and formatting
xlabel('X', 'FontSize', 12);
ylabel('Y', 'FontSize', 12);
zlabel('Z', 'FontSize', 12);
title(sprintf('Miller Indices (%d%d%d) Plane Visualization', h, k, l), ...
      'FontSize', 16, 'FontWeight', 'bold');

% Set view angle
view(45, 30);

% Set axis limits
xlim([-0.5, n_cells*a+0.5]);
ylim([-0.5, n_cells*a+0.5]);
zlim([-0.5, n_cells*a+0.5]);

% Add legend
legend('Atoms', '(210) Plane', 'Unit Cell', 'Location', 'best');

% Add lighting for better visualization
camlight('headlight');
lighting gouraud;

hold off;
rotate3d on;