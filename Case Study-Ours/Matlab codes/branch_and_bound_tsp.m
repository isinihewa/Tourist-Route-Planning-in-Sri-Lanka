function [bestTour, bestCost] = branch_and_bound_tsp(D)
% Simple branch-and-bound using depth-first search with greedy bound
n = size(D,1);
bestCost = inf; bestTour = [];
start = 1;
visited = false(1,n);
visited(start)=true;

% DFS recursion
function dfs(tour, cost, visited)
    if cost >= bestCost, return; end
    if numel(tour) == n
        % close the tour
        total = cost + D(tour(end), tour(1));
        if total < bestCost
            bestCost = total; bestTour = tour;
        end
        return;
    end
    % order candidates by nearest to last to improve pruning
    rem = find(~visited);
    last = tour(end);
    [~, order] = sort(D(last, rem));
    rem = rem(order);
    for v = rem
        visited(v)=true;
        dfs([tour v], cost + D(last,v), visited);
        visited(v)=false;
    end
end

dfs(start,0,visited);
% rotate bestTour so it starts at 1 for consistency
if ~isempty(bestTour)
    k = find(bestTour==1);
    bestTour = circshift(bestTour, [0, -(k-1)]);
end
end