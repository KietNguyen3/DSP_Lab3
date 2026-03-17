// ── Define x(n) ──────────────────────────────────
n      = -3:3;
xn     = zeros(1, length(n));
for i = 1:length(n)
    ni = n(i);
    if ni >= -3 & ni <= -1 then
        xn(i) = 1 + ni/3;
    elseif ni >= 0 & ni <= 3 then
        xn(i) = 1;
    else
        xn(i) = 0;
    end
end
xorigin = 4;  // n=0 is at index 4

disp('x(n) values:');
disp(xn);

// ── Part (b1): fold then delay by 4 ──────────────
// fold: y1(n) = x(-n)
y1n      = xn($:-1:1);
y1origin = length(xn) - xorigin + 1;  // = 4

// delay by 4: y2(n) = y1(-n-4)
y2n      = y1n;
y2origin = y1origin - 4;  // = 0

// ── Part (b2): delay by 4 then fold ──────────────
// delay by 4: d(n) = x(n-4)
dn      = xn;
dorigin = xorigin - 4;  // = 0

// fold: y3(n) = d(-n) = x(-n-4)
y3n      = dn($:-1:1);
y3origin = length(dn) - dorigin + 1;  // = 8

// ── Part (c): x(-n+4) ────────────────────────────
// fold then advance by 4 (same as b1 result)
y4n      = y1n;
y4origin = y1origin + 4;  // advance: origin shifts right

// ── Plotting ─────────────────────────────────────
nx  = (1 - xorigin)  : (length(xn)  - xorigin);
ny2 = (1 - y2origin) : (length(y2n) - y2origin);
ny3 = (1 - y3origin) : (length(y3n) - y3origin);
ny4 = (1 - y4origin) : (length(y4n) - y4origin);

clf();

subplot(411);
title('(a) x(n)');
xlabel('n'); ylabel('x(n)');
plot2d3(nx, xn, style=2); plot(nx, xn, 'ob'); xgrid();
a1=gca(); a1.data_bounds=[-9, -0.5; 8+1, 1.5];

subplot(412);
title('(b1) Fold then Delay by 4: x(-(n-4)) = x(-n+4)');
xlabel('n'); ylabel('y(n)');
plot2d3(ny2, y2n, style=5); plot(ny2, y2n, 'or'); xgrid();
a2=gca(); a2.data_bounds=[-9, -0.5; 9, 1.5];

subplot(413);
title('(b2) Delay by 4 then Fold: x(-n-4)');
xlabel('n'); ylabel('y(n)');
plot2d3(ny3, y3n, style=3); plot(ny3, y3n, 'og'); xgrid();
a3=gca(); a3.data_bounds=[-9, -0.5; 9, 1.5];

subplot(414);
title('(c) x(-n+4)');
xlabel('n'); ylabel('y(n)');
plot2d3(ny4, y4n, style=6); plot(ny4, y4n, 'om'); xgrid();
a4=gca(); a4.data_bounds=[-9, -0.5; 9, 1.5];
