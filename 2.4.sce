funcprot(0)

xn      = [2, 3, 4, 5, 6];
xorigin = 3;
nx      = (1-xorigin):(length(xn)-xorigin);
// nx = [-2, -1, 0, 1, 2]

// ── Fold x(n) to get x(-n) ──────────────────────
xn_fold   = xn($:-1:1);          // [6, 5, 4, 3, 2]
fold_orig = length(xn) - xorigin + 1;  // 5-3+1 = 3
nfold     = (1-fold_orig):(length(xn_fold)-fold_orig);
// nfold = [-2, -1, 0, 1, 2]  (symmetric, same range)

// ── Even and Odd parts ───────────────────────────
// Since nx and nfold are the same range, no padding needed
xe = (xn + xn_fold) / 2;   // [4, 4, 4, 4, 4]
xo = (xn - xn_fold) / 2;   // [-2,-1, 0, 1, 2]

disp('x(n)  = '); disp(xn);
disp('xe(n) = '); disp(xe);
disp('xo(n) = '); disp(xo);
disp('xe(n) + xo(n) = '); disp(xe + xo);  // should equal xn

// ── Plot ─────────────────────────────────────────
clf();

subplot(311);
plot2d3(nx, xn, style=2); plot(nx, xn, 'ob');
title('x(n) = {2,3,4,5,6}'); xlabel('n'); xgrid();
a=gca(); a.data_bounds=[nx(1)-1, -3; nx($)+1, 7];

subplot(312);
plot2d3(nx, xe, style=3); plot(nx, xe, 'og');
title('xe(n) = Even part = [x(n)+x(-n)]/2'); xlabel('n'); xgrid();
a=gca(); a.data_bounds=[nx(1)-1, -3; nx($)+1, 7];

subplot(313);
plot2d3(nx, xo, style=5); plot(nx, xo, 'or');
title('xo(n) = Odd part = [x(n)-x(-n)]/2'); xlabel('n'); xgrid();
a=gca(); a.data_bounds=[nx(1)-1, -3; nx($)+1, 7];
