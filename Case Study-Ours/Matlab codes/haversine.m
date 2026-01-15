function d = haversine(p1,p2)
% p1, p2 = [lat, lon] in degrees
R = 6371; % Earth radius in km
lat1 = deg2rad(p1(1)); lon1 = deg2rad(p1(2));
lat2 = deg2rad(p2(1)); lon2 = deg2rad(p2(2));
dlat = lat2-lat1; dlon = lon2-lon1;
a = sin(dlat/2).^2 + cos(lat1).*cos(lat2).*sin(dlon/2).^2;
c = 2*atan2(sqrt(a), sqrt(1-a));
d = R*c;
end