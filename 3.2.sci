funcprot(0)
function [yn, yorigin] = advance(xn, xorigin, k)
    yn = xn;
    yorigin = xorigin + k;
    
    nx = (1 - xorigin) : (length(xn) - xorigin);
    ny = (1 - yorigin) : (length(yn) - yorigin);
    
    xmin = min(min(nx), min(ny));
    xmax = max(max(nx), max(ny));
    
//-------------Plotting------------
    clf();
    
    subplot(211);
    plot2d3(nx, xn, style=2);
    plot(nx, xn, style='ob');
    xlabel('n');
    ylabel('x(n)');
    title('x(n) - Original Signal');
    xgrid();
    ax1 = gca();
    ax1.data_bounds = [xmin - 1, min(xn)-1 ; xmax + 1, max(xn)+1];
    
    subplot(212);
    plot2d3(ny, yn, style=5);
    plot(ny, yn, style='or');
    xlabel('n');
    ylabel('y(n)');
    title('y(n) = x(n - ' + string(k) + ') [yorigin = ' + string(yorigin) + ' ]');
    xgrid()
    ax2 = gca();
    ax2.data_bounds = [xmin - 1, min(xn)-1 ; xmax + 1, max(xn)+1];
    
endfunction

//--------Demo------------
[yn, yorigin] = advance([1,-2,3,6], 3, 1);
disp('yn: ');disp(yn)
disp('yorigin: ');disp(yorigin)
