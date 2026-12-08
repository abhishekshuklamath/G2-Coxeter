# W3_local_cohomology.sage
#
# Purpose
#   Hilbert function and first local cohomology of the saturated ideal of the
#   G2 Coxeter Deligne--Lusztig surface W_3 in P^6 over F_3, giving
#   h^0(O_{W_3}(d)) for small d; in particular h^0(O_{W_3}(3)) = 77, i.e.
#   H^0(O_{P^6}(3)) -> H^0(O_{W_3}(3)) is surjective.
#
# Supports
#   Paper I, Remark 5.10 (label rem:W3h1), "a computer calculation; a
#   consistency check, not used".  Not used in any proof.
#
# Method
#   S = F_3[x0..x6], I = saturation of the defining equations of W_3 by the
#   irrelevant ideal.  For d in Z, H^0(O_W(d)) = (S/I)_d + H^1_m(S/I)_d.
#   H^1_m(S/I) has finite length and lives in degrees >= 1 (W is integral, so
#   H^0(O_W(d)) = 0 for d < 0 and = k for d = 0).  Let l be a linear form that
#   is a nonzerodivisor on S/I (checked below: (I : l) = I).  For speed, the
#   coordinates are changed by a random invertible matrix (fixed seed) and l
#   is taken to be the last variable x6; this changes neither the Hilbert
#   function nor the local cohomology.  From
#   0 -> (S/I)(-t) --l^t--> S/I -> S/(I + l^t) -> 0 one gets
#       H^0_m(S/(I+l^t))_j = ker( l^t : H^1_m(S/I)_{j-t} -> H^1_m(S/I)_j ).
#   If b is the top degree of H^1_m(S/I), the top degree of H^0_m(S/(I+l^t))
#   is exactly b + t.  Hence if that top degree is < 2t, then b < t, l^t kills
#   H^1_m(S/I), and H^1_m(S/I)_d = H^0_m(S/(I+l^t))_{d+t} for all d.  The script
#   checks this condition.  H^0_m(S/(I+l^t)) = sat(I+l^t)/(I+l^t) is read off
#   from Hilbert series.
#
# Run
#   sage W3_local_cohomology.sage > W3_local_cohomology.out
#
# Expected runtime: about 1-3 minutes.
# Software: SageMath (passagemath 10.8) with Singular.  Deterministic (fixed
#   random seed for the coordinate change).

import time
set_random_seed(20261208)
T0 = time.time()

q = 3
k = GF(3)
S = PolynomialRing(k, 'x', 7, order='degrevlex')
x = S.gens()

# coordinates x = (a, x3, a') with a = (x0,x1,x2), a' = (x4,x5,x6);
# Frobenius image y = Fx = (b, y3, b')
a = vector(S, x[0:3]); x3 = x[3]; ap = vector(S, x[4:7])
b = vector(S, [c**q for c in a]); y3 = x3**q; bp = vector(S, [c**q for c in ap])
Qf = a.dot_product(ap) - x3**2                          # the quadric Q
I1 = a.cross_product(b) - x3*bp + y3*ap                 # I(x, Fx) = 0
I2 = ap.cross_product(bp) + x3*b - y3*a                 # II(x, Fx) = 0
Bf = a.dot_product(bp) + ap.dot_product(b) - 2*x3*y3    # B(x, Fx) = 0
J = S.ideal([Qf] + list(I1) + list(I2) + [Bf])

m = S.ideal(x)
I = J.saturation(m)[0]
print("q = %d over F_%d" % (q, k.characteristic()))
print("saturated ideal: Krull dim of S/I =", I.dimension(), "(affine cone of a surface)")
P = I.hilbert_polynomial()
print("Hilbert polynomial of S/I:", P)

D = 12
PS = PowerSeriesRing(QQ, 'T', default_prec=D + 30)
def HF(ideal, n):
    s = PS(ideal.hilbert_series())
    return [s[i] for i in range(n + 1)]
hfI = HF(I, D)
print("Hilbert function of S/I, d = 0..%d:" % D, hfI)

# Change coordinates by a random invertible matrix A (fixed seed) and take
# l = x6 in the new coordinates (a general linear form; keeping l a variable,
# the last one in degrevlex order, makes the saturations fast).  Hilbert
# functions and local cohomology do not change under a linear change of
# coordinates.
while True:
    A = random_matrix(k, 7, 7)
    if A.is_invertible():
        break
sub = list(A * vector(x))
I = S.ideal([g(sub) for g in I.gens()])
l = x[6]
assert I.quotient(S.ideal(l)) == I
print("random coordinate change applied; l = x6 is a nonzerodivisor on S/I: (I : l) == I")

t = 8
It = I + S.ideal(l**t)
Its = It.saturation(m)[0]
# H^0_m(S/(I+l^t)) has finite length: difference of Hilbert series is a polynomial
diff = It.hilbert_series() - Its.hilbert_series()   # HS(S/(I+l^t)) - HS(S/sat)
assert diff.denominator().is_constant(), "difference of Hilbert series is not a polynomial"
diff = PolynomialRing(QQ, 'T')(list(diff.numerator())) / QQ(diff.denominator())
coeffs = {j: ZZ(c) for j, c in enumerate(diff.list()) if c != 0}
print("t = %d: nonzero dims of H^0_m(S/(I+l^t))_j :" % t, coeffs)
top = max(coeffs) if coeffs else -1
assert top < 2*t, "condition top < 2t fails; increase t"
H1 = {j - t: c for j, c in coeffs.items()}
print("top degree %d < 2t = %d, so H^1_m(S/I)_d = H^0_m(S/(I+l^t))_{d+t}" % (top, 2*t))
print("nonzero dims of H^1_m(S/I)_d:", H1)
for d in range(0, 7):
    h0 = hfI[d] + H1.get(d, 0)
    print("d = %d: dim (S/I)_d = %d, dim H^1_m(S/I)_d = %d, h^0(O_W(d)) = %d, chi(O_W(d)) = %d"
          % (d, hfI[d], H1.get(d, 0), h0, P(d)))
print()
print("RESULT: h^0(O_{W_3}(3)) = %d (cubic forms: %d = %d - %d vanishing on W_3);"
      % (hfI[3] + H1.get(3, 0), hfI[3], binomial(9, 3), binomial(9, 3) - hfI[3]))
print("        H^1_m(S/I)_3 = %d, so every section of O_{W_3}(3) = K_{W_3} is the restriction of a cubic."
      % H1.get(3, 0))
print("total time %.1f s" % (time.time() - T0))
