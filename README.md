# G2-Coxeter-surfaces

Computer calculations cited in two papers on the Coxeter Deligne–Lusztig surfaces of the split groups of rank two, especially the G2 surfaces W_q in P^6.

## What this is

Each script reproduces one computation that the papers say was done by computer. Next to each script is its output (`<name>.out`), produced by running the script exactly as shown below. **None of these computations is used in any proof**, as both papers state. They are consistency checks, or computed values that the papers label as computed and not proved.

## The papers

- **Paper I.** A. Shukla, *The G2 Coxeter Deligne–Lusztig surfaces are counterexamples to Shioda's conjecture in every positive characteristic*, preprint, 2026.
- **Paper II.** A. Shukla, *Divisors on Coxeter Deligne–Lusztig varieties of types B_n, C_n and G_2*, preprint, 2026.

Remark and table numbers below are those of the current preprint versions.

## Scripts

| Script | Paper | Remark / table | What it computes | Expected output |
|---|---|---|---|---|
| `paperI/W3_local_cohomology.sage` | I | Remark 5.10 | Saturated ideal of W_3 ⊂ P^6 over F_3: its Hilbert function and H^1_m(S/I), giving h^0(O_{W_3}(d)) | h^0(O_{W_3}(3)) = 77 = dim (S/I)_3, so H^0(O_{P^6}(3)) → H^0(O_{W_3}(3)) is surjective |
| `paperI/hermitian_substitution.sage` | I | Remark 4.12 | The substitution taking φ = a0^{q+1} − a1 a2^q + a2 a1^q to κ^{-1}(y0^{q+1}+y1^{q+1}+y2^{q+1}) over F_{q^4} (part (b)); also the p = 2 identity of part (a) | (b) holds for q = 3, 5, 9, with μ ∉ F_{q^2}; (a) holds for q = 2, 4, 8 |
| `paperII/sp6_dprime.py` | II | Remark 4.8 | The numbers d'(λ) of Step 5 of the proof of Theorem E (type C_n) | n = 3, q = 2: −512, 280, −35, 1, −56, 7 (sum −315), so dim ρ_3 = 7; for 2 ≤ n ≤ 8, the power-sum identities, d'(1) = (−1)^n q^{n²} and d'(−q^{n−1}) = d_n hold symbolically |
| `paperII/line_lattice_det.sage` | II | Remark 5.7(2) | Lattice L spanned by the N rational lines of W_q, with Gram matrix (1−2q)I + A | \|det L\| = 2^13·3^6 (q = 2), 2^78·3^143 (q = 3); 2^b 3^c q^{χ−1} = 2^13·3^6, resp. 2^78·3^141 |
| `paperII/rank2_boundary_coefficients.py` | II | Remark 6.3, Table 1; §8, open problem (3) | Boundary coefficients of Ξ and K − Ξ in D1, D2 on both compactified Coxeter surfaces | All six rows of Table 1. The negative coefficients −(q²−q+2)/(q³+1) for ²A3, −(q²−2q+2)/(q⁴−q³+q²−q+1) for ²A4, −(q³−q²−q+2)/(q⁴−q²+1) for ³D4 and −2(q0−1)²/(q²−2q0q+q−2q0+1) for ²F4; at q0 = 1 all coefficients are ≥ 0 |
| `paperII/W2_cohomology.sage` | II | Remark 6.11 | Saturated ideal of W_2 ⊂ P^6 over F_2: generators, Hilbert polynomial, minimal free resolution, and Ext^5 and Ext^6 by local duality | Generators in degrees 2, 3 (×8), 4; Hilbert polynomial (21/2)m(m−1)+7; resolution of length 6; regularity 4; h^0(O(1)) = 7, h^1(O) = 1, h^0(O(2)) = 28 (27 from quadrics), h^1(O(m)) = 0 for m ≥ 2 and m ≤ −1 |
| `paperII/hermitian_point_counts.sage` | II | Remark 6.4 | Point counts of C = {φ = 0} and of the Hermitian curve for q = 3 | \|C(F_9)\| = 4, \|C(F_81)\| = 28, \|Hermitian(F_9)\| = 28 |

Paper I also refers to Paper II for two other computer results: h^1(O_{W_2}) = 1, and the Deligne–Illusie vanishing test for O_{W_2}(m). Both come from `paperII/W2_cohomology.sage`. Paper I's discussion also mentions the boundary coefficients for the twisted groups; those come from `paperII/rank2_boundary_coefficients.py`.

All outputs in this repository match the values printed in the papers.

## Requirements

- SageMath 10.8 (tested with passagemath 10.8), including its Singular interface, for the `.sage` scripts.
- Python 3 with SymPy (tested with SymPy 1.14.0) for the `.py` scripts.

All scripts are deterministic. Where a random choice is made (a general linear form in `W3_local_cohomology.sage`), the random seed is fixed.

## How to run

From inside `paperI/` or `paperII/`:

```
sage W3_local_cohomology.sage          > W3_local_cohomology.out           # Paper I,  about 1 minute
sage hermitian_substitution.sage       > hermitian_substitution.out        # Paper I,  seconds
python3 sp6_dprime.py                  > sp6_dprime.out                    # Paper II, seconds
sage line_lattice_det.sage             > line_lattice_det.out              # Paper II, about 1 minute
python3 rank2_boundary_coefficients.py > rank2_boundary_coefficients.out   # Paper II, seconds
sage W2_cohomology.sage                > W2_cohomology.out                 # Paper II, seconds
sage hermitian_point_counts.sage       > hermitian_point_counts.out        # Paper II, seconds
```

The header of each script says what it computes, the method, and which remark it supports.

## License

The scripts are released under the MIT License (see `LICENSE`). If you use them, please cite the papers (see `CITATION.cff`).
