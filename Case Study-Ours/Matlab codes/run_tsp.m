% run_tsp.m
clear; close all; clc;

%% Kandy dataset (example coordinates: [lat,lon])
kandy_names = {...
    'Temple of the Tooth', 'Peradeniya Botanic Gardens', 'Kandy Lake', ...
    'Bahirawakanda Vihara', 'Udawattakele Forest', 'Ceylon Tea Museum', ...
    'Kandy View Point', 'Asgiri Maha Viharaya' };
kandy_coords = [
    7.2931,80.6406;
    7.2716,80.5950;
    7.2910,80.6386;
    7.3061,80.6488;
    7.2939,80.6336;
    7.2550,80.5936;
    7.2960,80.6540;
    7.2900,80.6420];

n = size(kandy_coords,1);
D = zeros(n);
for i=1:n
    for j=1:n
        if i==j, D(i,j)=0; else D(i,j)=haversine(kandy_coords(i,:),kandy_coords(j,:)); end
    end
end

fprintf('Running Branch-and-Bound on Kandy dataset (n=%d)\n', n);
[bestTour, bestCost] = branch_and_bound_tsp(D);
fprintf('B&B best cost: %.3f km\n', bestCost);
fprintf('Tour order:\n');
for k=1:length(bestTour)
    fprintf('%d: %s\n', k, kandy_names{bestTour(k)});
end

% Plot Kandy tour
figure; utils_plot_tour(kandy_coords,bestTour,kandy_names,'Kandy - Optimal Tour (B&B)');

%% Full Sri Lanka dataset (major cities) - example coords
cities = { 'Colombo',6.9271,79.8612;
           'Negombo',7.2083,79.8333;
           'Anuradhapura',8.3114,80.4037;
           'Sigiriya',7.9497,80.7605;
           'Polonnaruwa',7.9391,81.0000;
           'Dambulla',7.8741,80.6529;
           'Kandy',7.2906,80.6337;
           'Nuwara Eliya',6.9497,80.7899;
           'Ella',6.8390,81.0440;
           'Yala',6.3610,81.5870;
           'Tissamaharama',6.2270,81.1181;
           'Mirissa',5.9485,80.4600;
           'Galle',6.0535,80.2210;
           'Bentota',6.4024,79.9855;
           'Trincomalee',8.5873,81.2152;
           'Jaffna',9.6615,80.0255 };

m = size(cities,1);
coords = zeros(m,2);
names = cell(m,1);
for i=1:m
    names{i} = cities{i,1};
    coords(i,:) = [cities{i,2}, cities{i,3}];
end

% Build distance matrix
Dfull = zeros(m);
for i=1:m
    for j=1:m
        if i==j, continue; end
        Dfull(i,j) = haversine(coords(i,:), coords(j,:));
    end
end

%% Run Genetic Algorithm
opts.popSize = 200;
opts.generations = 800;
opts.crossoverRate = 0.9;
opts.mutationRate = 0.15;
opts.tournamentSize = 5;
opts.eliteCount = 2;

fprintf('\nRunning Genetic Algorithm on full Sri Lanka dataset (m=%d)\n', m);
[bestGA, bestGACost, history] = ga_tsp(Dfull, opts);
fprintf('GA best cost: %.3f km\n', bestGACost);
fprintf('GA best route:\n');
for k=1:length(bestGA)
    fprintf('%d: %s\n', k, names{bestGA(k)});
end

% Plot GA tour
figure; utils_plot_tour(coords,bestGA,names,'Sri Lanka - GA Best Tour');

% Plot convergence
figure; plot(history); xlabel('Generation'); ylabel('Best Cost (km)'); title('GA Convergence'); grid on;
