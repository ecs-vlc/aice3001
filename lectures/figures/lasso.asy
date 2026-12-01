// Lasso (overfitting.tex): why the L1 penalty gives sparse solutions.
// Three cases side by side, for one weight w_s with training error
// E(w) = c (w - w*)^2 + 0.2 and penalty eta |w|:
//   (a) small gain from the feature: w_lasso = 0 exactly (|E'(0)| <= eta)
//   (b) a large w*: the weight is kept, but shrunk by eta/(2c)
//   (c) the same w* as (a) with higher curvature c: kept, shrunk less
// Frames are cumulative (each adds to the last), 4 per case, so the
// printable PDF shows the finished picture.  A legend replaces labels on
// the curves.
import myutil;
import graph;

unitsize(1.9cm);
real xmin = -0.3, xmax = 0.8, ymax = 0.7, eta = 0.2;
real gap = 0.55;                     // between panels
real[] wstar = {0.15, 0.4, 0.2};
real[] curv  = {0.5, 0.5, 1.0};
string[] title = {"(a) small gain", "(b) large $w_s^*$", "(c) steeper error"};

pen perr = red + linewidth(0.8), ppen = blue + linewidth(0.8),
    pL = heavygreen + linewidth(0.8);

real lasso(real ws, real c) {        // minimiser of c (w - ws)^2 + eta |w|
  real w = ws - eta/(2c);
  return w > 0 ? w : 0;
}

transform T(int j) { return shift(j*(xmax - xmin + gap), 0); }

void legendRow(int row, pen p, string s) {
  pair o = T(3)*(0, ymax - 0.22*row);
  draw(o--o + (0.2, 0), p);
  label(s, o + (0.25, 0), E, fontsize(9pt));
}

void panel(int j, int stage) {       // stage 0..3: how much is drawn
  real ws = wstar[j], c = curv[j];
  real E(real w) { return c*(w - ws)^2 + 0.2; }
  real L(real w) { return E(w) + eta*abs(w); }
  transform t = T(j);
  draw(t*((xmin, 0)--(xmax, 0)), Arrow(5));
  draw(t*((0, 0)--(0, ymax)), Arrow(5));
  label("$w_s$", t*(xmax, 0), E, fontsize(9pt));
  label(title[j], t*((xmin + xmax)/2, ymax + 0.04), N, fontsize(9pt));
  draw(t*graph(E, xmin, 0.75), perr);
  draw(t*((ws, 0)--(ws, -0.02)));
  label("$w_s^*$", t*(ws, -0.02), S, fontsize(9pt));
  if (stage >= 1) draw(t*((xmin, -xmin*eta)--(0, 0)--(xmax, xmax*eta)), ppen);
  if (stage >= 2) draw(t*graph(L, xmin, 0.72), pL);
  if (stage >= 3) {
    real wl = lasso(ws, c);
    draw(t*((wl, L(wl))--(wl, -0.26)), heavygreen + dashed);
    dot(t*(wl, L(wl)), heavygreen);
    label("$w_s^{\mathrm{lasso}}$", t*(wl, -0.26), S, heavygreen + fontsize(9pt));
  }
}

for (int j = 0; j < 3; ++j)
  for (int stage = 0; stage < 4; ++stage) {
    // invisible box so every frame is the same size
    draw(box(T(0)*(xmin - 0.05, -0.52), T(3)*(1.25, ymax + 0.3)), invisible);
    for (int i = 0; i < j; ++i) panel(i, 3);
    panel(j, stage);
    legendRow(0, perr, "$\|\mathbf{X}\bm{w} - \bm{y}\|^2$");
    if (j > 0 || stage >= 1) legendRow(1, ppen, "$\eta\,|w_s|$");
    if (j > 0 || stage >= 2) legendRow(2, pL, "$L$, the sum");
    ship();
    erase();
  }
