function c = tour_cost(D, tour)
% closed tour cost
n = numel(tour);
c = 0;
for k=1:n-1
    c = c + D(tour(k), tour(k+1));
end
c = c + D(tour(end), tour(1));
end