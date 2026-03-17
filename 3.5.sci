funcprot(0);
function [yn, yorigin] = multi(x1, x1origin, x2, x2origin)
    //Determine nx1, nx2, ny
    nx1 = [1 - x1origin : length(x1) - x1origin];
    nx2 = [1 - x2origin : length(x2) - x2origin];
    
    xmin = min(min(nx1), min(nx2));
    xmax = max(max(nx1), max(nx2));
    
    ny = [xmin:xmax];
    
    start1 = nx1(1) - ny(1) + 1;
    start2 = nx2(1) - ny(1) + 1;
    
    //Pad x1, x2 with zeros
    x1_pad = zeros(1, length(ny));
    x2_pad = zeros(1, length(ny));
    
    //Inserting elements to padded 
    x1_pad(start1 : start1 + length(x1) - 1) = x1;
    x2_pad(start2 : start2 + length(x2) - 1) = x2;
    
    //Calculate y signal
    yn = x1_pad .* x2_pad;
    yorigin = 1 - ny(1);
    
    //-----------Plotting----------
    clf();
    
    subplot(311);
    title('x1(n) Signal');
    xlabel('n');
    ylabel('x1(n)');
    plot2d3(nx1, x1, style=6);
    plot(nx1, x1, style='om');
    a1 = gca()
    a1.data_bounds = [xmin - 1, min(x1) - 1; xmax + 1, max(x1) + 1];
    xgrid();
    
    subplot(312);
    title('x2(n) Signal');
    xlabel('n');
    ylabel('x2(n)');
    plot2d3(nx2, x2, style=2);
    plot(nx2, x2, style='ob');
    a2 = gca()
    a2.data_bounds = [xmin - 1, min(x2) - 1; xmax + 1, max(x2) + 1];
    xgrid();
    
    subplot(313);
    title('y(n) Signal');
    xlabel('n');
    ylabel('y(n)');
    plot2d3(ny, yn, style=5);
    plot(ny, yn, style='or');
    a3 = gca();
    a3.data_bounds = [xmin - 1, min(yn) - 1; xmax + 1, max(yn) + 1];
    xgrid();
endfunction

//-----------Demo--------------
[yn, yorigin] = multi([0, 1, 3, -2], 2, [5, 1, 1, 2, 3], 4);
disp('yn: '); disp(yn);
disp('yorigin: '); disp(yorigin);


