function [yn, yorigin] = delay(xn, xorigin, k)

    // y(n) = x(n-k): values unchanged, origin shifts right by k
    yn      = xn;
    yorigin = xorigin - k;

    // Build n-axis for x(n)
    nx = (1 - xorigin) : (length(xn) - xorigin);

    // Build n-axis for y(n)
    ny = (1 - yorigin) : (length(yn) - yorigin);

    // Common x-axis limits for both subplots
    xmin = min(min(nx), min(ny)) - 1;
    xmax = max(max(nx), max(ny)) + 1;

    // ---- Plot ----
    clf();

    // Subplot 1: x(n)
    subplot(2, 1, 1);
    title('x(n) - Original Signal');
    xlabel('n');
    ylabel('x(n)');
    xgrid();
    plot2d3(nx, xn, style=2);   // blue vertical bars
    plot(nx, xn, 'ob');                    // blue circles
    ax1 = gca();
    ax1.data_bounds = [xmin, min(xn)-1 ; xmax, max(xn)+1];

    // Subplot 2: y(n)
    subplot(2, 1, 2);
    title('y(n) = x(n - ' + string(k) + ')  [yorigin = ' + string(yorigin) + ']');
    xlabel('n');
    ylabel('y(n)');
    xgrid();
    plot2d3(ny, yn, style=5);   // red vertical bars
    plot(ny, yn, 'or');                    // red circles
    ax2 = gca();
    ax2.data_bounds = [xmin, min(yn)-1 ; xmax, max(yn)+1];

endfunction

// ── Demo ──────────────────────────────────────────
[yn, yorigin] = delay([1, -2, 3, 6], 3, 1);
disp('yn      = '); disp(yn);
disp('yorigin = '); disp(yorigin);
