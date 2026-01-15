function [bestInd, bestCost, history] = ga_tsp(D, opts)
% D: distance matrix
n = size(D,1);
popSize = opts.popSize;
generations = opts.generations;
P = zeros(popSize,n);
% initialize
for i=1:popSize
    P(i,:) = randperm(n);
end
% seed with nearest neighbor
P(1,:) = nearest_neighbor(D,1);

fitness = inf(popSize,1);
for i=1:popSize
    fitness(i) = tour_cost(D, P(i,:));
end
[bestCost, bi] = min(fitness); bestInd = P(bi,:);
history = zeros(1,generations);

for g=1:generations
    newP = zeros(size(P));
    % elitism
    [~, idxs] = sort(fitness);
    newP(1:opts.eliteCount,:) = P(idxs(1:opts.eliteCount),:);
    cur = opts.eliteCount+1;
    while cur <= popSize
        % selection
        a = tournament_select(fitness, opts.tournamentSize);
        b = tournament_select(fitness, opts.tournamentSize);
        parent1 = P(a,:); parent2 = P(b,:);
        if rand < opts.crossoverRate
            child1 = ordered_crossover(parent1, parent2);
            child2 = ordered_crossover(parent2, parent1);
        else
            child1 = parent1; child2 = parent2;
        end
        % mutation
        if rand < opts.mutationRate, child1 = swap_mutation(child1); end
        if rand < opts.mutationRate, child2 = swap_mutation(child2); end
        newP(cur,:) = child1; cur=cur+1;
        if cur<=popSize, newP(cur,:) = child2; cur=cur+1; end
    end
    P = newP;
    for i=1:popSize
        fitness(i) = tour_cost(D, P(i,:));
    end
    [fc, fi] = min(fitness);
    if fc < bestCost
        bestCost = fc; bestInd = P(fi,:);
    end
    history(g) = bestCost;
end
end

%% helper functions
function idx = tournament_select(fitness, t)
popSize = numel(fitness);
cand = randi(popSize, [1,t]);
[~,mi] = min(fitness(cand));
idx = cand(mi);
end

function child = ordered_crossover(p1,p2)
n = numel(p1);
pt = sort(randi([1,n],1,2)); a=pt(1); b=pt(2);
child = zeros(1,n);
child(a:b) = p1(a:b);
pos = b+1; if pos>n, pos=1; end
for k=1:n
    ii = mod(b+k-1,n)+1;
    if ~ismember(p2(ii), child)
        child(pos) = p2(ii);
        pos = pos+1; if pos>n, pos=1; end
    end
end
end

function v = swap_mutation(ind)
n = numel(ind);
i = randi(n); j = randi(n);
while j==i, j=randi(n); end
v = ind; tmp = v(i); v(i)=v(j); v(j)=tmp;
end