% 435MHz Yagi-Uda Antenna Simulation
% Assumed for element diameter = 0.0085*lambda
%% Parameters 
f = 435e6;
c = 3e8;
lambda = c / f; 
diameter = 0.00635; % diameter of the rods [mm]


%% correction factor for diameter = 0.00635
delta = (diameter/lambda) - 0.0085;
correction_factor = delta * (-8.57);


%% Driven Element
myDrivenElement = dipole(Length=(0.466+correction_factor)*lambda, Width=0.00635, Tilt = 90,TiltAxis =[0,1,0]);

%% Yagi array elements
spacing = lambda;
yagiAntenna = yagiUda(...
    Exciter=myDrivenElement, ...
    NumDirectors=3, ...
    ReflectorLength=(0.482+correction_factor)*lambda, ... % Reflector Length
    ReflectorSpacing=0.2*spacing, ...
    DirectorLength=(([0.428+correction_factor, 0.424+correction_factor, 0.428+correction_factor])*lambda), ... % Director Lengths
    DirectorSpacing=[0.2, 0.2, 0.2]*spacing);



%% Graphs 

% 3D radiation pattern
figure(1);
pattern(yagiAntenna,f);
title("3D Radiation Pattern");

% Azimuth radiation pattern (left/right)
figure(2);
patternAzimuth(yagiAntenna,f);
title("Azimuth Radiation Pattern");

% Elevation radiation pattern 
figure(3);
patternElevation(yagiAntenna,f);
title("Elevation Radiation Pattern");

% reflection coefficient s[1,1]
freq_range= linspace(400e6,500e6,501);
figure(4);
s = sparameters(yagiAntenna,freq_range);
rfplot(s,1,1);
title("Reflection Coefficient s[1,1]");
ylabel("S[1,1] dB");

% VSWR
figure(5);
vswr(yagiAntenna,freq_range,50);
title("VSWR");
yline(2, 'r--', 'VSWR = 1');


% Antenna geometry
figure(6);
show(yagiAntenna);
title("Yagi-Uda Antenna Geometry");

% Input impedance
figure(7);
impedance(yagiAntenna, freq_range);
title("Input Impedance");

% Surface current distribution (optional)
figure(8);
current(yagiAntenna, f);
title("Surface Current Distribution");

%% Element Lengths

L_reflector = (0.482+correction_factor)*lambda;
L_driven = (0.466+correction_factor)*lambda;
L_dir1 = (0.428 + correction_factor) * lambda;
L_dir2 = (0.424 + correction_factor) * lambda;
L_dir3 = (0.428 + correction_factor) * lambda;

fprintf('Reflector:      %.2f in\n', L_reflector*39.3701);
fprintf('Driven Element: %.2f in\n', L_driven*39.3701);
fprintf('Director 1:     %.2f in\n', L_dir1*39.3701);
fprintf('Director 2:     %.2f in\n', L_dir2*39.3701);
fprintf('Director 3:     %.2f in\n', L_dir3*39.3701);
fprintf('Spacing:        %.2f in\n',0.2*lambda*39.3701);
fprintf('Boom Length:    %.2f in\n',0.8*lambda*39.3701);



%% Export Figures

mkdir('Plots');

exportgraphics(figure(1), 'Plots/3D_Pattern.png', 'Resolution', 300);
exportgraphics(figure(2), 'Plots/Azimuth_Pattern.png', 'Resolution', 300);
exportgraphics(figure(3), 'Plots/Elevation_Pattern.png', 'Resolution', 300);
exportgraphics(figure(4), 'Plots/S11.png', 'Resolution', 300);
exportgraphics(figure(5), 'Plots/VSWR.png', 'Resolution', 300);
exportgraphics(figure(6), 'Plots/Antenna_Geometry.png', 'Resolution', 300);
exportgraphics(figure(7), 'Plots/Input_Impedance.png', 'Resolution', 300);