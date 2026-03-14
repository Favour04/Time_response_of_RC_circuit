s = tf('s');
R = 100000;
C = 2.2*10^-6;
G = 0.95/(C*R*s+1);
bode(G)
title("RC Circuit Frequency Response (R = 100KOhms, C = 2.2uF)");

