K = 20; %15  % sqrt of number of sample points 
lBound = -5;  rBound = 5; % interval
testCount = 30;

% test functions
% f = @(x,y) sin(x)+cos(0.3*pi*y); % good
% f = @(x,y) x.^2+y.^2; % very bad
% f = @(x,y) peaks(x, y); % bad
 f = @(x,y) exp(-((x - 1).^2 + (y + 2).^2)); % good
% f = @(x,y) abs(x) + abs(y); % bad
% f = @(x,y) 1 ./ (1 + x.^2 + y.^2); % good
% f = @(x,y) mod(floor(x) + floor(y), 2); % very bad

% Evenly spaced sample
[X, Y] = meshgrid(linspace(lBound, rBound, K), linspace(lBound, rBound, K));
Z = f(X,Y);
points = [X(:),Y(:)];
values = Z(:);
fprintf("Evenly spaced sample ");
test_interpolation(points,values,testCount,1e-1,f);
Zt = get_Zt(X,Y,points,values);

% Sampled at chebyshev points
[Xc, Yc] = chebyshev_grid(K, rBound);
cpoints = [Xc(:), Yc(:)];
cvalues = f(cpoints(:,1), cpoints(:,2));
fprintf("Chebyshev sample ");
test_interpolation(cpoints,cvalues,testCount,1e-1,f);
Ztc = get_Zt(X,Y,cpoints,cvalues);

% Plot
my_plot(X,Y,Z,Zt);
my_plot(X,Y,Z,Ztc);

