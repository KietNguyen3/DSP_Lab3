funcprot(0)

xn      = [0, 0, 1, 1, 1, 1, 0.5, 0.5, 0, 0];
xorigin = 4;
nx      = (1-xorigin):(length(xn)-xorigin);

// ── (a) x(n-2): delay by 2 ──────────────────────
an      = xn;
aorigin = xorigin - 2;
na      = (1-aorigin):(length(an)-aorigin);

// ── (b) x(4-n): fold then delay 4 ───────────────
bn         = xn($:-1:1);
bfold_orig = length(xn) - xorigin + 1;
borigin    = bfold_orig - 4;
nb         = (1-borigin):(length(bn)-borigin);

// ── (c) x(n+2): advance by 2 ────────────────────
cn      = xn;
corigin = xorigin + 2;
nc      = (1-corigin):(length(cn)-corigin);

// ── (d) x(n)u(2-n) ──────────────────────────────
dn = xn;
for i = 1:length(xn)
    if nx(i) > 2 then
        dn(i) = 0;
    end
end
nd = nx;

// ── (e) x(n-1)δ(n-3) = x(2)·δ(n-3) ─────────────
val_e = xn(xorigin + 2);   // x(2) = 1
ne    = [3];
en    = [val_e];

// ── (f) x(n²) ───────────────────────────────────
nf = -3:3;
fn = zeros(1, length(nf));
for i = 1:length(nf)
    ni  = nf(i);
    idx = ni^2 + xorigin;
    if idx >= 1 & idx <= length(xn) then
        fn(i) = xn(idx);
    end
end

// ── (g)(h) Even and Odd parts ───────────────────
xn_fold   = xn($:-1:1);
fold_orig = length(xn) - xorigin + 1;
nfold     = (1-fold_orig):(length(xn_fold)-fold_orig);

ng_min = min(min(nx), min(nfold));
ng_max = max(max(nx), max(nfold));
ng     = ng_min:ng_max;

x_pad  = zeros(1, length(ng));
xf_pad = zeros(1, length(ng));
s1 = nx(1)    - ng(1) + 1;
s2 = nfold(1) - ng(1) + 1;
x_pad( s1 : s1+length(xn)-1)      = xn;
xf_pad(s2 : s2+length(xn_fold)-1) = xn_fold;

xe = (x_pad + xf_pad) / 2;
xo = (x_pad - xf_pad) / 2;

// ── Plotting ─────────────────────────────────────
clf();

subplot(421);
plot2d3(nx, xn, style=2); plot(nx, xn, 'ob');
title('x(n)'); xlabel('n'); xgrid();
a=gca(); a.data_bounds=[nx(1)-1, -0.2; nx($)+1, 1.3];

subplot(422);
plot2d3(na, an, style=2); plot(na, an, 'ob');
title('(a) x(n-2)'); xlabel('n'); xgrid();
a=gca(); a.data_bounds=[na(1)-1, -0.2; na($)+1, 1.3];

subplot(423);
plot2d3(nb, bn, style=5); plot(nb, bn, 'or');
title('(b) x(4-n)'); xlabel('n'); xgrid();
a=gca(); a.data_bounds=[nb(1)-1, -0.2; nb($)+1, 1.3];

subplot(424);
plot2d3(nc, cn, style=3); plot(nc, cn, 'og');
title('(c) x(n+2)'); xlabel('n'); xgrid();
a=gca(); a.data_bounds=[nc(1)-1, -0.2; nc($)+1, 1.3];

subplot(425);
plot2d3(nd, dn, style=6); plot(nd, dn, 'om');
title('(d) x(n)u(2-n)'); xlabel('n'); xgrid();
a=gca(); a.data_bounds=[nd(1)-1, -0.2; nd($)+1, 1.3];

subplot(426);
plot2d3([-1,ne,5], [0,en,0], style=5); plot(ne, en, 'or');
title('(e) x(n-1)d(n-3)'); xlabel('n'); xgrid();
a=gca(); a.data_bounds=[-1, -0.2; 5, 1.5];

subplot(427);
plot2d3(nf, fn, style=3); plot(nf, fn, 'og');
title('(f) x(n^2)'); xlabel('n'); xgrid();
a=gca(); a.data_bounds=[nf(1)-1, -0.2; nf($)+1, 1.3];

subplot(428);
plot2d3(ng, xe, style=2); plot(ng, xe, 'ob');
plot2d3(ng, xo, style=5); plot(ng, xo, 'or');
title('(g)(h) Even=blue Odd=red'); xlabel('n'); xgrid();
a=gca(); a.data_bounds=[ng(1)-1, -0.8; ng($)+1, 1.3];
