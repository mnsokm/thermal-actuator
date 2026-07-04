%% ================================================================
%  Electro-Thermal Model for 8 Chevron Beams
%  Calculates temperature rise due to Joule heating
%  Uses parallel thermal paths (air + silicon conduction)
% ================================================================

clear; clc;

% -------------------------
% 1) GEOMETRY OF ONE BEAM
% -------------------------

L = 400e-6;     % Beam length (m)
w = 7e-6;       % Beam width (m)
t = 25e-6;      % Beam thickness (m)

% Electrical cross-sectional area (for current flow)
A_elec = w * t;         % m^2

% Area facing substrate (for air-gap heat conduction)
A_air = L * w;          % m^2


% -------------------------
% 2) MATERIAL PROPERTIES
% -------------------------

rho   = 1e-4;    % Electrical resistivity of doped silicon (ohm*m) common for highly doped silicon
k_si  = 130;     % Thermal conductivity of silicon (W/m*K) common for highly dope silicon
k_air = 0.026;   % Thermal conductivity of air (W/m*K)


% -------------------------
% 3) STRUCTURE DETAILS
% -------------------------

N = 8;           % Number of beams (assumed electrically in parallel)

V = 6.5331;           % Applied voltage across the actuator (Volts)
d = 2e-6;        % Air gap between beam and substrate (m)


% ================================================================
%  ELECTRICAL CALCULATIONS
% ================================================================

% Resistance of ONE beam
% R = rho * L / A
% Derived from: R = rho * (length / cross-sectional area)
R_beam =  rho * L / A_elec;

% Equivalent resistance of all 8 beams in parallel
% Parallel rule: R_eq = R_beam / N
R_eq = R_beam / N;

% Power dissipated in ONE beam (Joule heating)
% P = V^2 / R
% Each parallel beam sees full voltage
P_beam = V^2 / R_beam;

% Total electrical power in entire actuator
P_total = N * P_beam;


% ================================================================
%  THERMAL RESISTANCE CALCULATIONS
% ================================================================

% -------------------------------------------------
% (A) Air-gap thermal resistance (downward heat flow)
% Rth_air = d / (A * k_air)
% Analogous to electrical resistance: R = L / (kA)
% -------------------------------------------------
Rth_air = d / (A_air * k_air);


% -------------------------------------------------
% (B) Silicon conduction to anchors (along beam)
% For a uniformly heated beam anchored at both ends:
%
% Rth_si = L / (8 * k_si * A_elec)
%
% The factor 8 comes from solving the 1D heat equation
% with uniform internal heat generation.
% -------------------------------------------------
Rth_si = L / (8 * k_si * A_elec);


% -------------------------------------------------
% (C) Total thermal resistance
% Air and silicon paths act in PARALLEL:
%
% 1/R_total = 1/R_air + 1/R_si
% -------------------------------------------------
Rth_total = 1 / ( (1/Rth_air) + (1/Rth_si) );


% ================================================================
%  TEMPERATURE RISE
% ================================================================

% Steady-state temperature rise:
% DeltaT = P * R_th   (thermal Ohm's law)
dT_beam = P_beam * Rth_total;
% Convert to Celsius

T_ambient_C = 25;                 % Assumed ambient temperature (°C)
T_final_C = T_ambient_C + dT_beam; % Final beam temperature in °C


% ================================================================
%  DISPLAY RESULTS
% ================================================================

fprintf('\n===== ELECTRICAL RESULTS =====\n');
fprintf('Resistance per beam:       %.2f ohm\n', R_beam);
fprintf('Equivalent resistance (8): %.2f ohm\n', R_eq);
fprintf('Power per beam:            %.4f W\n', P_beam);
fprintf('Total power (8 beams):     %.4f W\n', P_total);

fprintf('\n===== THERMAL RESULTS =====\n');
fprintf('Rth_air:    %.3e K/W\n', Rth_air);
fprintf('Rth_si:     %.3e K/W\n', Rth_si);
fprintf('Rth_total:  %.3e K/W\n', Rth_total);

fprintf('\nEstimated Temperature Rise per Beam: %.2f K\n', dT_beam);
fprintf('\n===== TEMPERATURE RESULTS =====\n');
fprintf('Temperature Rise: %.2f K\n', dT_beam);
fprintf('Final Beam Temperature: %.2f °C\n', T_final_C);

%% --- Thermal elongation + displacement from elongation ---

% Given beam length and prebend angle
L = 400e-6;                 % beam length (m)
alpha_deg = 3;              % prebend angle (degrees)
alpha = deg2rad(alpha_deg); % convert to radians for MATLAB trig

% Silicon coefficient of thermal expansion (typical near room temp)
alpha_si = 2.6e-6;          % 1/K

% Temperature rise from your thermal model (K)
DeltaT = dT_beam         % K (same numerical value as °C rise)

% 1) Beam elongation due to heating
DeltaL = L * alpha_si * DeltaT;   % m

% 2) Resulting displacement due to elongation (your equation)
d_disp = sqrt( (L + DeltaL)^2 - (L*cos(alpha))^2 ) - L*sin(alpha);  % m

% --- Display ---
fprintf('\n===== THERMAL EXPANSION RESULTS =====\n');
fprintf('DeltaT:           %.2f K\n', DeltaT);
fprintf('Elongation DeltaL: %.4e m (%.3f um)\n', DeltaL, DeltaL*1e6);
fprintf('Displacement d:    %.4e m (%.3f um)\n', d_disp, d_disp*1e6);



%% Pivot Stiffness Calculation


% --- 1. Material & Geometric Parameters ---
E = 169e9;              % Young's Modulus of Silicon (Pa)
t = 25e-6;              % Structural thickness (m)
w_p = 3.5e-6;             % Width of the pivot flexure (m)
L_p = 155e-6;            % Length of the pivot flexure (m)
L_in = 100e-6;           % Distance from pivot to actuator push point (m)

% --- 2. Moment of Inertia (I) ---
% For rotation in the horizontal plane, we bend the width (w_p)
I_p = (t * w_p^3) / 12;

% --- 3. Rotational Stiffness (K_theta) ---
% Units: Newton-meters per radian (Nm/rad)
K_theta = (E * I_p) / L_p;

% --- 4. Reflected Linear Stiffness (k_pivot) ---
% How the actuator "feels" the pivot at distance L_in
% Units: Newtons per meter (N/m)
k_pivot = K_theta / (L_in^2);

% --- 5. Display Results ---
fprintf('--- Pivot Analysis Results ---\n');
fprintf('Moment of Inertia (I):    %.4e m^4\n', I_p);
fprintf('Rotational Stiffness (Kt): %.4e Nm/rad\n', K_theta);
fprintf('Reflected Stiffness (kp):  %.4e N/m\n', k_pivot); 

%% Actuator Stiffness due to beams (in the direction of actuator movement)

E = 169e9;              % Young's Modulus of Silicon (Pa)
t = 25e-6;              % Structural thickness (m)
w_beam = 7e-6;          % width of beams
L_beam = 400e-6;        % length of beam
beam_ang = 3;           % pre-bend angle of beam
A = w_beam * t;
beam_num = 8;            % number of beams
I_beam = (t * w_beam^3) / 12;


k_axial = ((E*A)/L_beam)*(sind(beam_ang))^2;    % axial stiffness of beams (along its length)
k_bend = ((12*E*I_beam)/((L_beam)^3))*(cosd(beam_ang))^2; % bending/lateral stiffness of beam

k_beam_y = k_axial + k_bend;       %stiffness of beam in actuator displacement direction

k_actuator = k_beam_y * beam_num;   % total stiffness due to 8 beams


fprintf('Stiffness of single beam in actuator direction: %.4e N/m \n', k_beam_y);
fprintf('Total actuator stiffness due to 8 beams: %.4e N/m \n', k_actuator);





%% Reflected Tether Stiffness Calculation (150um Placement from Pivot)


% --- 1. Material & Geometric Parameters ---
E = 169e9;              % Young's Modulus of Silicon (Pa)
t = 25e-6;              % Device thickness (m)
w_teth = 3.5e-6;          % Width of tether legs (m)
L_teth = 125e-6;        % Length of tether legs (m)

% --- 2. Leverage Points ---
L_in = 100e-6;           % Distance: Pivot to Actuator Push Point (m)
L_teth_dist = 150e-6;   % Distance: Pivot to Tether Attachment (m)

% --- 3. Physical Stiffness of the Tethers (kx) ---
% Moment of Inertia for one tether leg (bending in x-direction)
I_x = (t * w_teth^3) / 12;

% Stiffness of a single leg (clamped-guided beam model)
k_leg = (12 * E * I_x) / (L_teth^3)

% Total Suspension: 2 tethers, each with 2 legs in series (folded flexure)
% k_tether_total = 2 * (k_leg / 2) = k_leg
k_tether_total = k_leg; 

% --- 4. Reflection Calculation (The Leverage Square Law) ---
% R is the ratio of how much the tether moves vs the actuator
R = L_teth_dist / L_in; 

% Reflected stiffness at the actuator push point
k_reflected_tether = k_tether_total * (R^2);

% --- 5. Display Results ---
fprintf('--- Tether Analysis (150um from Pivot) ---\n');
fprintf('Physical Stiffness (k_suspension):  %.2f N/m\n', k_tether_total);
fprintf('Leverage Ratio (R):                %.2f\n', R);
fprintf('TOTAL Reflected Stiffness:         %.2f N/m\n', k_reflected_tether);
%% Total stiffness (Pivot + tethers) 
% Calculate total stiffness by summing pivot and tether contributions
k_lever_total = k_pivot + k_reflected_tether;

%variables
x_free = d_disp -(3.5e-6);                % how much the actuator would displace if there was no lever


%efficiency ratio from actuator stiffness and total lever stiffness
eff_ratio = k_actuator/(k_actuator + k_lever_total);

%total reduced displacement of actuator due to total lever stiffness
x_reduced = x_free * eff_ratio;

% --- 6. Display Total Results ---
fprintf('--- Total Stiffness Analysis ---\n');
fprintf('Total Lever Stiffness:          %.2f N/m\n', k_lever_total);
fprintf('Efficiency Ratio:               %.4f\n', eff_ratio);
fprintf('Reduced Displacement of Actuator: %.4e m\n', x_reduced);


%%
%force required to move the lever
F_applied = k_lever_total * x_reduced;
% --- 7. Display Force Results ---
fprintf('Force Required to Move Lever:    %.4e N\n', F_applied);

%% Bending stiffness of input arm (will it not deform under actuator force)

w_lever = 20e-6;
L_input_arm = 100e-6;
t = 25e-6;
E = 169e9; 
I_input_arm = (t * w_lever^3) / 12;
%this is a cantilever with one end fixed and the other free where force is
%applied. Its not a clamped-guided cantilever
k_input_arm = (3 * E * I_input_arm) / (L_input_arm^3);


x_bending = F_applied / k_input_arm;

fprintf('Stiffness of input arm: %.4e N/m \n',k_input_arm);
fprintf('Input Arm Bending Displacement: %.4e m\n', x_bending);
%% Nominal Pivot Stress with Fillet Geometric Compensation


% ----------------------------
% Given / defined parameters
% ----------------------------
E = 169e9;           % Young's modulus of silicon (Pa)

w_pivot = 3.5e-6;    % Pivot width (m)
d_in    = x_reduced;  % Input displacement at actuator push point (m)

L_in    = 100e-6;     % Input arm length (m) (pivot to push point)
L_phys  = 155e-6;    % Physical pivot length (m) (total length before fillet correction)

R_fillet = 5e-6;     % Fillet radius (m)
alpha    = 0.5;      % Fillet correction factor (dimensionless)
K_t = 1.25;  %stress concentration factor as long as R/w is greater than zero this value is 1.2 ~ 1.25

% ----------------------------
% Geometric compensation
% ----------------------------
% Effective flexure length reduced by fillets:
% L_eff = L_phys - 2*R*alpha
L_eff = L_phys - 2*R_fillet*alpha;

% Rotation approximation from small-angle lever geometry:
% theta ≈ d_in / L_in
theta = d_in / L_in;

% ----------------------------
% "Master equation" nominal stress
% ----------------------------
% sigma_nom = (3 * E * w_pivot * d_in) / (2 * L_in * (L_phys - 2*R*alpha))
sigma_nom = (3 * E * w_pivot * d_in) / (2 * L_in * L_eff);

sigma_nom_peak = (sigma_nom/1e6) * K_t; %peak stress

% ----------------------------
% Display results
% ----------------------------
fprintf('--- Pivot Stress w/ Fillet Compensation ---\n');
fprintf('Effective length (L_eff): %.4e m\n', L_eff);
fprintf('Rotation (theta):         %.4e rad\n', theta);

fprintf('Nominal stress:           %.2f MPa\n', sigma_nom/1e6);
fprintf('Peak Nominal stress:      %.2f PMa\n', sigma_nom_peak);

%% Resonance Frequency   (inplane and outplane)

% z direction
E = 169e9;           % Young's modulus of silicon (Pa)
t_z = 3.5e-6;
w_pivot_z = 25e-6;
L_pivot = 155e-6;

% moment of inertia of pivot in z direction
I_pivot_z = (t_z * w_pivot_z^3) / 12;

% Stiffness of pivot in z direction
k_pivot_z = (E * I_pivot_z) / (L_pivot);

%Stiffness of tethers in z direction
w_teth_z = 25e-6;          % Width of tether legs (m)
L_teth_z = 125e-6;        % Length of tether legs (m)

% --- 3. Physical Stiffness of the Tethers (kx) ---
% Moment of Inertia for one tether leg (bending in x-direction)
I_tether_leg_z = (t_z * w_teth_z^3) / 12;

% Stiffness of a single leg (clamped-guided beam model)
k_leg_z = (12 * E * I_tether_leg_z) / (L_teth_z^3);

% Total Suspension: 2 tethers, each with 2 legs in series (folded flexure)
% k_tether_total = 2 * (k_leg / 2) = k_leg
k_tether_total_z = k_leg_z;



% d_pivot_pivot = 0;           % distance from pivot to pivot
d_tether_pivot = 150e-6;     % distance from tether to pivot

L_left = 100e-6;           % distance from left end to pivot
L_right = 1200e-6;         % distance from right end to pivot 

volume_left = (20e-6) * (100e-6) * (25e-6);
m_left = 2329 * volume_left;
volume_right = (20e-6) * (1200e-6) * (25e-6);
m_right = 2329 * volume_right;

%total out of plane rotational stiffness in z direction

K_theta_total_z = k_pivot_z + k_tether_total_z * (d_tether_pivot^2);
J_total = ((1/3) * m_left * (L_left)^2) + ((1/3) * m_right * (L_right)^2)



fz_outplane = (1/(2*pi)) * sqrt(K_theta_total_z / J_total);

%-------------------------------------------------------------------------

%in-plane rotational stiffness (pivot + tether)

d_pivot_pivot = 0;           % distance from pivot to pivot
d_tether_pivot = 150e-6;     % distance from tether to pivot

L_left = 100e-6;           % distance from left end to pivot
L_right = 1200e-6;         % distance from right end to pivot 

volume_left = (20e-6) * (L_left) * (25e-6);
m_left = 2329 * volume_left;
volume_right = (20e-6) * (L_right) * (25e-6);
m_right = 2329 * volume_right;


K_theta_total = K_theta  + k_tether_total * (d_tether_pivot^2);
J_total = ((1/3) * m_left * (L_left)^2) + ((1/3) * m_right * (L_right)^2);



fz_inplane = (1/(2*pi)) * sqrt(K_theta_total / J_total);


fprintf('Total moment of inertia (J): %.4e kg*mg^2\n',J_total);
fprintf('In-plane resonance frequncy: %.4e Hz \n',fz_inplane);
fprintf('Total in-plane rotation Stiffness: %.4e N/m \n',K_theta_total);



fprintf('Out-of-plane resonance frequncy (tip tilting in z direction): %.4e Hz \n',fz_outplane);
fprintf('Total out-of-plane rotation Stiffness: %.4e N/m \n',K_theta_total_z);

%% Total amplified displacement

L_input = 100e-6;        % Distance from pivot to actuator push point (m)
L_output = 1200e-6;      % Distance from pivot to right output tip (m)

% --- 2. Calculate Geometric Amplification Factor ---
% A = L_out / L_in
amp_factor = L_output / L_input;

a = x_reduced 

disp_amp = x_reduced * amp_factor;


fprintf('Amplified Displacement: %.4e m \n', disp_amp);