// Typical generalisation (overfitting.tex): a population of machines whose
// risks r (expected loss) have prior Beta(a, b0).  A machine of risk r gets a
// training example right with probability 1 - r, so after m examples the
// machines that still have zero training loss have risks ~ Beta(a, b0 + m).
// Frames add m = 0, 2, 5, 10, 20 in turn (cumulative, so the printable PDF
// shows the whole family); earlier curves are pale.
import myutil;

real xu = 190bp, yu = 7.6bp;        // r from 0 to 1; one unit of density
int a = 7, b0 = 7;
int[] ms = {0, 2, 5, 10, 20};

real logGamma(int n) {              // log((n-1)!)
  real s = 0;
  for (int i = 2; i < n; ++i) s += log(i);
  return s;
}
real density(real r, int b) {
  if (r <= 0 || r >= 1) return 0;
  return exp((a-1)*log(r) + (b-1)*log(1-r)
             + logGamma(a+b) - logGamma(a) - logGamma(b));
}
pair P(real r, real y) { return (xu*r, yu*y); }

void drawAxes() {
  // invisible box so every frame is the same size
  draw(box(P(0, 0) - (58, 22), P(1, 6.6) + (8, 6)), invisible);
  draw(P(0, 6.2)--P(0, 0)--P(1, 0)--P(1, 6.2));
  draw(P(0.5, 0)--P(0.5, 0) - (0, 3));
  label("$0$", P(0, 0), S);
  label("$1$", P(1, 0), S);
  label("risk, $r = \mathbb{E}[\ell]$", P(0.5, 0) - (0, 3), S);
  label("$\mathbb{P}[r|\ell_t=0]$", P(0, 4), W, blue);
  label("numbers: $m$, the training examples", P(1, 6.6), SW, fontsize(8pt));
}

guide curve(int b) {
  guide c;
  for (int i = 0; i <= 400; ++i) c = c--P(i/400, density(i/400, b));
  return c;
}

for (int k = 0; k < ms.length; ++k) {
  drawAxes();
  for (int j = 0; j <= k; ++j)      // curves first, then labels on top
    draw(curve(b0 + ms[j]),
         (j == k ? blue + linewidth(1) : paleblue + linewidth(0.8)));
  for (int j = 0; j <= k; ++j) {
    int b = b0 + ms[j];
    real mode = (a - 1)/(a + b - 2);
    label("$" + string(ms[j]) + "$", P(mode, density(mode, b)), N,
          (j == k ? blue : gray(0.45)) + fontsize(8pt), Fill(white));
  }
  ship();
  erase();
}
