function test_interpolation(points,values,n,tol,f) % Sample points, val, test count, tol, true function
    fails = 0;
    passes = 0;
    largest_error = 0;
    for i = 1 : n
        test_point = -5 + 10 * rand(1,2);
        xt = test_point(1);
        yt = test_point(2);
        my = radial_interpolate(points,values,test_point);
        tr = f(xt,yt);
        error = abs(my-tr);
        largest_error = max(error,largest_error);
        if error > tol
            fails = fails + 1;
            % fprintf("Test Failed at %f,%f. my:%f true:%f error:%f\n",xt,yt,my,tr,error);
        else
            passes = passes + 1;
            % fprintf("Test passed at %f,%f. my:%f true:%f error:%f\n",xt,yt,my,tr,error);
        end
    end
    fprintf("Failed %d times, passed %d times, max error %f \n",fails,passes, largest_error);
end