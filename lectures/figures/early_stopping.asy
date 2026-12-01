import myutil;
size(500,0);
import graph;

real r = 0.0001;
int t=100;

real f(real s) {return 20*(1.0-(1.0-r*s*s)**t);}
real g(real s) {return 20*s*s/(s*s + 1/(r*t));}

draw((0,23)--(0,0)--(110,0), Arrows);
label("$s_k$", (110,0), E);
for(int i=0; i<=1; ++i) {
  draw((0,20i)--(-1,20*i));
  label(string(i), (-2,20*i), W);
}


draw(graph(f,0,100), blue);
label("$1-(1-r\,s_k^2)^t$", (100,20), E, blue);

ship();

label("Rapid convergence to optimum for large $s_k$", (98,20), NW);
label("Slow convergence to optimum for small $s_k$", (5,0), NE);
ship();


draw(graph(g,0,100), red);
label("Ridge regression: $\frac{s^2_k}{s_k^2 + \eta}$", (15,10), E, red);
label("$\eta = \frac{1}{r\,t}$", (60,10), E, red);

ship();
