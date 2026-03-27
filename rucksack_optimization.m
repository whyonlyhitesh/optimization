% Published on whyonlyhitesh.github
% Comes under the Self Study series of essays at whyonlyhitesh.substack
%
%% Rucksack
%
% Example: Rucksack Problem
% You are preparing for a mountain expedition and have a rucksack that can carry at most 20 kg. You have the following items available: Item(weight in kg, Utility Points)
% Tent(5,10)
% Sleeping Bag(3,7)
% Stove(2, 5)
% Food Pack(4,8)
% Water Bottle(3,8)
% First Aid(1,6)
% Rope(3,3)
% Objective: Maximize the total utility points you carry in your rucksack without exceeding the 20 kg weight limit.
% Constraints:
% You cannot split items (i.e., either take an item completely or not at all).
% The total weight must not exceed 20 kg.

% Defining Variables
% Optimvar gives us the optimum value of the variable in the given ...
% conditions
te = optimvar('tent', 'Type', 'integer', 'LowerBound', 0, 'UpperBound', 1);
sl = optimvar('sleeping', 'Type', 'integer', 'LowerBound', 0, 'UpperBound', 1);
st = optimvar('stove', 'Type', 'integer', 'LowerBound', 0, 'UpperBound', 1);
fp = optimvar('food_packet', 'Type', 'integer', 'LowerBound', 0, 'UpperBound', 1);
wb = optimvar('water_bottle', 'Type', 'integer', 'LowerBound', 0, 'UpperBound', 1);
fa = optimvar('first_aid', 'Type', 'integer', 'LowerBound', 0, 'UpperBound', 1);
ro = optimvar('rope', 'Type', 'integer', 'LowerBound', 0, 'UpperBound', 1);


% Constraints Logic, from the example problem
constraints.weight = 5*te + 3*sl + 2*st + 4*fp + 3*wb + 1*fa + 3*ro <= 20;

% Objective Function Optimproblem takes the constraints and the question to
% find the optimum result. 
utility = 10*te + 7*sl + 5*st + 8*fp + 8*wb + 6*fa + 3*ro;
problem = optimproblem('Objective', -utility, 'Constraints', constraints);

% Running the problem, for optimisation
solution = solve(problem);

% Extracting the variables from solution, of milling, rapid_prototyping ...
% and 3d printing
solution.tent
solution.sleeping
solution.stove
solution.food_packet
solution.water_bottle
solution.first_aid
solution.rope
