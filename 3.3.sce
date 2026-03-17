function [yn, yorigin] = fold(xn, xorigin)
    yn = xn($:-1:1);
    yorigin = length(xn) - xorigin + 1;
    
    //Build n-axis for both 
    nx = (1 - xorigin) : (length(xn) - xorigin);
    ny = (1 - yorigin) : (length(yn) - yorigin);
    
    xmin = min(min(nx), min(ny));
    xmax = max(max(nx), max(ny));
    
    clf();
    //--------Plotting------------
    subplot(211);
    title('x(n) - Original Signal');
    xlabel('n');
    ylabel('x(n)');
    plot2d3(nx, xn, style=2);
    plot(nx, xn, style='ob');
    xgrid();
    a1 = gca();
    a1.data_bounds = [xmin - 1, min(yn) - 1; xmax + 1, max(yn) + 1];

    subplot(212);
    title('y(n) = x(-n)[yorigin = ' + string(yorigin) + ']');
    xlabel('n');
    ylabel('y(n)');
    plot2d3(ny, yn, style=5);
    plot(ny, yn, style='or');
    xgrid();
    a2 = gca();
    a2.data_bounds = [xmin - 1, min(yn) - 1; xmax + 1, max(yn) + 1];
endfunction

//---------Demo--------
[yn, yorigin] = fold([1, -2, 3, 6], 3);
