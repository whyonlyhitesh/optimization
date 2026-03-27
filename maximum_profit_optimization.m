% Published on whyonlyhitesh.github
% Comes under the Self Study series of essays at whyonlyhitesh.substack
%
%% Max Profit
%
% Example: Linear Optimisation Problem: A factory produces three types of ...
% components using different manufacturing processes: milling, ...
% rapid prototyping (RP), and 3D printing. The factory has limited ...
% resources and must decide how many units of each component to ...
% produce to maximise total profit.
% 
% Total machine slots available: 60
% Total budget: $ 5,000
% Total manufacturing time: 600 days
% Maximum labour hours available: 400 hours
% Storage capacity: 50 components
% Milling:
% Cost per Slot ($): 80
% Time per Slot (days): 8
% Labour per Slot (hours): 3  
% Profit per Slot ($): 150
% Rapid Prototyping:
% Cost per Slot ($): 120
% Time per Slot (days): 12
% Labour per Slot (hours): 5  
% Profit per Slot ($): 250
% 3D Printing:
% Cost per Slot ($): 200
% Time per Slot (days): 10
% Labour per Slot (hours): 6  

% Defining Variables
% Optimvar gives us the optimum value of the variable in the given ...
% conditions
m = optimvar('milling', 'Type', 'integer', 'LowerBound', 0);
p = optimvar('prining', 'Type', 'integer', 'LowerBound', 0);
r = optimvar('rapid_prototyping', 'Type', 'integer', 'LowerBound', 0);

% Constraints Logic, from the example problem
constraints.budget = 80*m + 120*r + 200*p <= 5000;
constraints.time   = 8*m + 12*r + 10*p <= 600;
constraints.labour = 3*m + 5*r + 6*p <= 400;
constraints.storage = m + r + p <= 50;

% Objective Function Optimproblem takes the constraints and the question to
% find the optimum result. 
profit = 150*m + 250*r + 200*p;
problem = optimproblem('Objective', -profit, 'Constraints', constraints);

% Running the problem, for optimisation
solution = solve(problem);

% Extracting the variables from solution, of milling, rapid_prototyping ...
% and 3d printing
solution.milling              % value of m
solution.rapid_prototyping    % value of r
solution.prining              % value of p