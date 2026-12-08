# hermitian_substitution.sage
#
# Purpose
#   Check the substitution identities that exhibit the curve
#       C = { phi = 0 },  phi = a0^(q+1) - a1*a2^q + a2*a1^q,
#   as a Hermitian curve:
#   (b) p odd: with kappa, nu in F_{q^2}, kappa^(q-1) = -1, nu^(q+1) = -1,
#       mu^(q+1) = 1/kappa, s = 1/(2*kappa), the substitution
#           a0 = mu*y0,  a1 = y1 + nu*y2,  a2 = s*(y1 - nu*y2)
#       gives phi = kappa^(-1) * (y0^(q+1) + y1^(q+1) + y2^(q+1))
#       in F_{q^4}[y0,y1,y2], and mu lies in F_{q^4} but not in F_{q^2}
#       (mu^(q^2-1) = -1).  Checked for q = 3, 5, 9.
#   (a) p = 2 (identity proved by hand in the remark; checked here as well):
#       a0 = x+y+z, a1 = x+z, a2 = y+z gives phi = x^(q+1)+y^(q+1)+z^(q+1)
#       over F_2, for q = 2, 4, 8.
#
# Supports
#   Paper I, Remark 4.12 (label rem:hermitian), "As a check (by computer;
#   not used), the identity in (b) holds in F_{q^4}[y0,y1,y2] for q = 3,5,9."
#   Not used in any proof.
#
# Run
#   sage hermitian_substitution.sage > hermitian_substitution.out
#
# Expected runtime: a few seconds.
# Software: SageMath (passagemath 10.8).  Deterministic.

print("(b) p odd: identity in F_{q^4}[y0,y1,y2]")
for q in [3, 5, 9]:
    K = GF(q**4, 't')
    g = K.multiplicative_generator()
    h = g**((q**4 - 1) // (q**2 - 1))          # generator of F_{q^2}^*
    kappa = h**((q + 1) // 2)                    # kappa^(q-1) = -1
    nu = h**((q - 1) // 2)                       # nu^(q+1) = -1
    assert kappa**(q - 1) == -1 and nu**(q + 1) == -1
    assert kappa**(q**2) == kappa and nu**(q**2) == nu   # both in F_{q^2}
    mu = (kappa**-1).nth_root(q + 1)             # mu^(q+1) = 1/kappa
    s = 1 / (2 * kappa)
    assert s**q == -s
    R = PolynomialRing(K, 'y0,y1,y2'); y0, y1, y2 = R.gens()
    a0 = mu*y0; a1 = y1 + nu*y2; a2 = s*(y1 - nu*y2)
    det = matrix(K, [[mu, 0, 0], [0, 1, nu], [0, s, -s*nu]]).det()
    phi = a0**(q + 1) - a1*a2**q + a2*a1**q
    ok = (phi == kappa**-1 * (y0**(q + 1) + y1**(q + 1) + y2**(q + 1)))
    print("  q = %d: identity holds: %s; substitution invertible (det != 0): %s; "
          "mu^(q^2-1) == -1 (so mu not in F_{q^2}): %s" % (q, ok, det != 0, mu**(q**2 - 1) == -1))

print("(a) p = 2: identity in F_2[x,y,z]")
R2 = PolynomialRing(GF(2), 'x,y,z'); X, Y, Z = R2.gens()
for q in [2, 4, 8]:
    a0 = X + Y + Z; a1 = X + Z; a2 = Y + Z
    print("  q = %d: identity holds: %s"
          % (q, a0**(q + 1) - a1*a2**q + a2*a1**q == X**(q + 1) + Y**(q + 1) + Z**(q + 1)))
