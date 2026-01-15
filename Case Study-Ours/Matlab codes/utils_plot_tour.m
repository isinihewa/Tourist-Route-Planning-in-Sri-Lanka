function utils_plot_tour(coords,tour,names,ttl)
plot(coords(:,2),coords(:,1),'o','MarkerSize',6,'MarkerFaceColor','k');
text(coords(:,2)+0.05,coords(:,1)+0.02,names);
hold on;
xt = coords([tour tour(1)],2); yt = coords([tour tour(1)],1);
plot(xt,yt,'-o','LineWidth',1.5);
xlabel('Longitude'); ylabel('Latitude'); title(ttl);
set(gca,'YDir','normal'); grid on; hold off;
end