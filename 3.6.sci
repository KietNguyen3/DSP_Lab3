funcprot(0);

function [yn, yorigin] = convolution(xn, xorigin, hn, horigin)
    // Compute convolution
    yn = conv(xn, hn);
    
    // Compute n-axis for x and h
    nx = (1 - xorigin) : (length(xn) - xorigin);
    nh = (1 - horigin) : (length(hn) - horigin);
    
    // y starts at nx(1)+nh(1), ends at nx($)+nh($)
    ny_start = nx(1) + nh(1);
    ny_end   = nx($) + nh($);
    ny       = ny_start : ny_end;
    
    // yorigin: position of n=0 in yn
    yorigin = 1 - ny(1);
    
    // Common axis bounds
    xmin = ny(1);
    xmax = ny($);
    
    clf();
    
    subplot(311);
    title('x(n) - Input Signal');
    xlabel('n');
    ylabel('x(n)');
    plot2d3(nx, xn, style=6);
    plot(nx, xn, 'om');
    a1 = gca();
    a1.data_bounds = [xmin - 1, min(xn) - 1; xmax + 1, max(xn) + 1];
    xgrid();
    
    subplot(312);
    title('h(n) - System Response');
    xlabel('n');
    ylabel('h(n)');
    plot2d3(nh, hn, style=2);
    plot(nh, hn, 'ob');
    a2 = gca();
    a2.data_bounds = [xmin - 1, min(hn) - 1; xmax + 1, max(hn) + 1];
    xgrid();
    
    subplot(313);
    title('y(n) = x(n)*h(n)  [yorigin = ' + string(yorigin) + ']');
    xlabel('n');
    ylabel('y(n)');
    plot2d3(ny, yn, style=5);
    plot(ny, yn, 'or');
    a3 = gca();
    a3.data_bounds = [xmin - 1, min(yn) - 1; xmax + 1, max(yn) + 1];
    xgrid();

endfunction

// ---- Demo ----
[yn, yorigin] = convolution([1, 2, 3], 2, [1, 1, 1], 1);
disp('yn      = '); disp(yn);
disp('yorigin = '); disp(yorigin);
