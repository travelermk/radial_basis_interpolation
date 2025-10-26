function Zt = get_Zt(X,Y,points,values)
    Zt = zeros(size(X));
    for i = 1 : size(X, 1)
        for j =  1 : size(X, 2)
            Zt(i, j) = radial_interpolate(points, values, [X(i, j), Y(i, j)]);
        end
    end

end