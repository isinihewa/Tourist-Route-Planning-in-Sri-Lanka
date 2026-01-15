function idx = nearest_neighbor(D, start)
n = size(D,1);
visited = false(1,n);
idx = zeros(1,n);
cur = start; idx(1)=cur; visited(cur)=true;
for k=2:n
    dists = D(cur,:);
    dists(visited)=inf;
    [~,nm]=min(dists);
    idx(k)=nm; visited(nm)=true; cur=nm;
end
end