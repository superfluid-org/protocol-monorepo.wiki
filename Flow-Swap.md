Formula
=======

```
$ sage -python maths/proofs.py 
==== Uniswap Equations ====
Liquidity Equation: 	(Delta_a + L_a)*(Delta_b + L_b) == L_a*L_b
Output Function:    	-Delta_a*L_b/(Delta_a + L_a)
Price Function:     	L_b/(Delta_a + L_a)
==== Flowswap Equations ====
Liquidity Equation: 	(q*f_b(t) + L_a + f_a(t))*(L_b + f_a(t)/q + f_b(t)) == L_a*L_b
q Function:         	[
q == -(L_a + f_a(t))/(L_b + f_b(t)),
q == -f_a(t)/f_b(t)
]
Price Function:     	-((L_b + f_b(t))*f_a(t)/(L_a + f_a(t)) - f_b(t))/((L_a + f_a(t))*f_b(t)/(L_b + f_b(t)) - f_a(t))
-((L_b + f_b(t))*f_a(t)/(L_a + f_a(t)) - f_b(t))/((L_a + f_a(t))*f_b(t)/(L_b + f_b(t)) - f_a(t))
```