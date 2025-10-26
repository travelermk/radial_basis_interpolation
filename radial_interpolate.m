function  interp_val = radial_interpolate(x,y,p) % points, values, a point as row vectors.
    N = size(y,1);
    A = zeros(N,N);
    interp_vec = zeros(N,1);
    for i = 1 : N 
        interp_vec(i,1) = get_phi(x(i,:),p);
        for j = 1 : N 
            A(i,j) = get_phi(x(j,:),x(i,:));
        end
    end
    w = A\y;
    interp_val = w' * interp_vec;
end