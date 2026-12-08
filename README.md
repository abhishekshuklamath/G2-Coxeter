# G2-Coxeter-surfaces

Computer calculations cited in the paper

> A. Shukla, *The G2 Coxeter Deligne–Lusztig surfaces are counterexamples to Shioda's conjecture in every positive characteristic*, preprint, 2026.

The paper studies the surfaces W_q ⊂ P^6 of points of the split Cayley hexagon that are equal or collinear to their Frobenius image.

## What this is

Each script reproduces one computation that the paper says was done by computer. Next to each script is its output (`<name>.out`), produced by running the script exactly as shown below. **None of these computations is used in any proof**, as the paper states. They are consistency checks.

Remark numbers below are those of the current preprint version.

## Scripts

| Script | Remark | What it computes | Expected output |
|---|---|---|---|
| `W3_local_cohomology.sage` | Remark 5.10 | Saturated ideal of W_3 ⊂ P^6 over F_3: its Hilbert function and H^1_m(S/I), giving h^0(O_{W_3}(d)) | h^0(O_{W_3}(3)) = 77 = dim (S/I)_3, so H^0(O_{P^6}(3)) → H^0(O_{W_3}(3)) is surjective |
| `hermitian_substitution.sage` | Remark 4.12 | The substitution taking φ = a0^{q+1} − a1 a2^q + a2 a1^q to κ^{-1}(y0^{q+1}+y1^{q+1}+y2^{q+1}) over F_{q^4} (part (b)); also the p = 2 identity of part (a) | (b) holds for q = 3, 5, 9, with μ ∉ F_{q^2}; (a) holds for q = 2, 4, 8 |

Both outputs in this repository match the values printed in the paper.

## Requirements

SageMath 10.8 (tested with passagemath 10.8), including its Singular interface.

Both scripts are deterministic. Where a random choice is made (a general linear form in `W3_local_cohomology.sage`), the random seed is fixed.

## How to run

```
sage W3_local_cohomology.sage    > W3_local_cohomology.out      # about 1 minute
sage hermitian_substitution.sage > hermitian_substitution.out   # seconds
```

The header of each script says what it computes, the method, and which remark it supports.

## License

The scripts are released under the MIT License (see `LICENSE`). If you use them, please cite the paper (see `CITATION.cff`).
