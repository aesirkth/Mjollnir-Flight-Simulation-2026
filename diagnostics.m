results_path = fullfile(fileparts(mfilename('fullpath')), ...
    'initial_values_config_simulated.mat');
initial_values_config_simulated = load(results_path, 'rocket_results');
results = initial_values_config_simulated.rocket_results;

t = reshape(results.t, 1, []);

figure
tiledlayout(2, 4);

% Altitude
position_z = reshape(results.position(3, :), 1, []);

nexttile
plot(t, position_z)
title("Altitude")

% Position
position_x = reshape(results.position(1, :), 1, []);
position_y = reshape(results.position(2, :), 1, []);

nexttile
plot(position_x, position_y)
title("Position")
xlabel("x")
ylabel("y")

% Wind direction
wind_x = results.atmosphere.wind_velocity(1, :);
wind_y = results.atmosphere.wind_velocity(2, :);
wind_speed = hypot(wind_x, wind_y);
valid_wind = isfinite(wind_speed) & wind_speed > 0;

mean_x = mean(wind_x(valid_wind) ./ wind_speed(valid_wind));
mean_y = mean(wind_y(valid_wind) ./ wind_speed(valid_wind));
mean_length = hypot(mean_x, mean_y);

nexttile
quiver(0, 0, mean_x / mean_length, mean_y / mean_length, 0, 'LineWidth', 2)

axis equal
axis([-1.1 1.1 -1.1 1.1])
xlabel("x")
ylabel("y")
title("Average wind direction")

% Wind speed
nexttile
plot(wind_speed, position_z)
xlabel("height [m]")
title("Wind speed [m/s]")

% Rotation rate
rotation_rate_x = reshape(results.rotation_rate(1, :), 1, []);
rotation_rate_y = reshape(results.rotation_rate(2, :), 1, []);
rotation_rate_z = reshape(results.rotation_rate(3, :), 1, []);

nexttile
plot(t, rotation_rate_x);
title("Rotation rate")
hold on
plot(t, rotation_rate_y);
plot(t, rotation_rate_z);
legend("x", "y", "z")
hold off

% Total mass
total_mass = reshape(results.mass_summed, 1, []);

nexttile
plot(t, total_mass);
title("Total mass");

% Center of mass
center_of_masses = vecnorm(results.center_of_mass_summed, 2, 1);

nexttile
plot(t, center_of_masses);
title("Center of mass, z")

% Thrust
thrust = vecnorm(results.engine.forces.thrust.vector, 2, 1);

nexttile
plot(t, thrust)
title("Thrust")