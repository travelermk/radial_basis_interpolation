function [X, Y] = chebyshev_grid(n, a)
    % Generate Chebyshev nodes in [-a, a]
    k = 1:n;
    x = a * cos(pi * (2*k - 1) / (2*n));
    [X, Y] = meshgrid(x, x);
end
