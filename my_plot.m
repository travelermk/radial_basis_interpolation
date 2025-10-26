function my_plot(X,Y,Z,Zt)
    zmin = min(min(min(Z)), min(min(Zt)));
    zmax = max(max(max(Z)), max(max(Zt)));
    
    % Plot the original surface
    figure;
    subplot(1,2,1);
    surf(X, Y, Z);
    xlabel('X'); ylabel('Y'); zlabel('Z');
    title('Original Function');
    zlim([zmin zmax]);
    
    % Plot the interpolated surface
    subplot(1,2,2);
    surf(X, Y, Zt);
    xlabel('X'); ylabel('Y'); zlabel('Z');
    title('RBF Interpolated Function');
    zlim([zmin zmax]);
end
