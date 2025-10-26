function phi = get_phi(pi, p) % point1, point2
    phi = 1 / sqrt(1 + (norm(pi - p))^2);
end