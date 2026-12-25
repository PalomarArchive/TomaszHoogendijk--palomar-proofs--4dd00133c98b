# Sums and differences of one set, the reverse direction: an exponent below 4/3

For every finite set $A$ with at least two elements in an abelian group,

```math
\boxed{\lvert A+A\rvert\le\lvert A-A\rvert^{4/3-106/66495}}.
```

Here $A+A$ is the set of all sums $a+b$ and $A-A$ the set of all differences $a-b$ with $a,b\in A$. Usually there are more differences than sums, but not always: $A=\lbrace 0,2,3,4,7,11,12,14\rbrace$ has 26 sums and 25 differences. The exponent is $4/3-106/66495=29518/22165\approx1.33174$. Freiman and Pigarev proved the bound with exponent $4/3$ in 1973. The first of the three parts of the proof gives the exponent $4/3-2/1377$ on its own.

The other direction, $\lvert A-A\rvert\le\lvert A+A\rvert^{4/3-1/912}$, is proved in the folder [freiman-pigarev](https://github.com/TomaszHoogendijk/lean-proofs/tree/main/freiman-pigarev) of lean-proofs. [Tao's list of optimization constants](https://teorth.github.io/optimizationproblems/constants/3e.html) records that direction as constant 3e. On 23 December 2026 its page mentions the direction proved here as a companion constant, the least $C$ with $\lvert A+A\rvert\le\lvert A-A\rvert^{C}$ for all finite nonempty sets of integers, gives $4/3$ as its upper bound and does not record it separately. This package proves that this least $C$ is at most $4/3-106/66495\lt 4/3$.

**Prior work.** The exponent $4/3$ is due to G. A. Freiman and V. P. Pigarev, *The relation between the invariants R and T* (Russian), Kalinin. Gos. Univ., Moscow, 1973, pp. 172–174. [Ruzsa (2016)](https://arxiv.org/abs/1601.04146) states both directions, $\lvert A+A\rvert^{3/4}\le\lvert A-A\rvert\le\lvert A+A\rvert^{4/3}$, and calls these the best exponents known. [Cutler, Pebody and Sarkar (2024)](https://arxiv.org/abs/2402.18297), Section 4.5, quote the same two bounds. The best construction known is due to D. Penman and M. Wells, *On sets with more restricted sums than differences*, Integers 13 (2013), #A57, Theorem 20: a set of 67 integers with 383 sums and 321 differences, so the least exponent is at least about $1.0306$. If both sides are first divided by $\lvert A\rvert$, the question is a different one, constant 3d of Tao's list, and [Lin and Li (2026)](https://arxiv.org/abs/2607.27199) proved that the classical exponent $2$ is the best possible there. The proof here works with Shannon entropy and conditionally independent copies, as in the entropy method for two sets of [Kleinwaks](https://hexagonmath.org/2610.00135v1) and [Tomar](https://hexagonmath.org/2611.00469v1) and the copies of [Katz and Tao (1999)](https://arxiv.org/abs/math/9906097). The two-set bounds also apply to one set, but they do not go below $4/3$. The proof uses the minimal-growth argument of [Petridis](https://arxiv.org/abs/1101.3507) and an information inequality from a family due to Matúš, see [Kaced and Romashchenko, Theorem 2](https://arxiv.org/abs/1207.5742). As far as I know, this result is new. A search on 23 December 2026 of Tao's list and its pull requests, arXiv, Zenodo, Palomar and GitHub found no upper bound below $4/3$ for this direction.

**Status.** Lean checks every step of the proof. Apart from Lean, the proof has been read only by AI. No human mathematician has checked it yet.

## How the proof works

Write $n=\lvert A\rvert$. Two classical facts give the exponent $4/3$: there are at most $n^2$ sums, and $n\lvert A+A\rvert\le\lvert A-A\rvert^2$. Both are close to equality only when $A$ has about $n^2$ sums and about $n^{3/2}$ differences, so the proof has to rule out such sets.

It takes one pair $(x,y)$ of elements of $A$ for each sum, picks one of these pairs at random and moves each endpoint while keeping the other fixed. Near the exponent $4/3$, the two moves together would reveal a substantial amount about the starting pair. But one move alone shares almost all its information with a difference, and an information inequality with five conditionally independent copies gives an upper bound that rules this out. This is Part I, with the exponent $4/3-2/1377$. Parts II and III keep terms that Part I discards and also use the inequality with eight copies, which gives $4/3-106/66495$. The written proof is in [PROOF.md](PROOF.md).

## The Lean package

[Challenge.lean](Challenge.lean) states the two theorems with deliberate `sorry` placeholders. It imports only Mathlib and repeats the two definitions it needs from [RStatement.lean](FreimanPigarevReverse/RStatement.lean): `IsAdmissible3eRev` and `C_3e_rev`.

| Theorem | Statement |
|---|---|
| `FP.reverse_theorem` | The bound above for every finite set with at least two elements in any type with `AddCommGroup` and `DecidableEq` |
| `FP.C_3e_rev_bounds` | $1\le C\le4/3-106/66495\lt 4/3$ for the least admissible exponent $C$, `C_3e_rev`, defined as on Tao's page |

[Solution.lean](Solution.lean) proves both from the development in [FreimanPigarevReverse](FreimanPigarevReverse). [comparator.json](comparator.json) names the two theorems and allows only the axioms `propext`, `Quot.sound` and `Classical.choice`. There is no `sorry` outside Challenge.lean and no `native_decide`. Part I on its own, with the exponent $4/3-2/1377$, is `FP.rev2_theorem` in [Rev2Main.lean](FreimanPigarevReverse/Rev2Main.lean).

The same proof, without Lean's module system, is in the folder [freiman-pigarev-reverse](https://github.com/TomaszHoogendijk/lean-proofs/tree/main/freiman-pigarev-reverse) of lean-proofs, with a table of its files. This package adds the module headers, moves the two theorems from `CrossMain.lean` to Solution.lean and states the first one directly, for groups in every universe. The proofs are otherwise unchanged. The 18 generated files are written by the Python scripts in [scripts](scripts), one `have` per entropy fact. The scripts need not be trusted, because Lean checks every fact. They need numpy and scipy, whose linear-program solver picks the facts and their exact weights. These commands reproduce the files byte for byte, the last one the 14 files of the estimates:

```sh
python3 scripts/gen_partner.py FreimanPigarevReverse/Partner.lean
python3 scripts/gen_pcopy.py FreimanPigarevReverse/PCopy.lean
python3 scripts/gen_copy.py 5 FreimanPigarevReverse/Copy5.lean
python3 scripts/gen_copy.py 8 FreimanPigarevReverse/Copy8.lean
python3 scripts/gen_cross.py write FreimanPigarevReverse 6
```

They were tested with Python 3.13, numpy 2.5 and scipy 1.18.

## Checking the proof

The package pins Lean and Mathlib 4.37.1. In this folder, run

```sh
lake exe cache get
lake build
lake comparator
```

`lake build` checks the proof. It takes five to ten minutes on four cores after the Mathlib cache is downloaded and needs a machine with about 16 GB of memory, because the largest file, Copy8.lean, uses up to 11 GB on its own. `lake comparator`, which needs Linux with bubblewrap, checks that Solution.lean proves exactly the statements of Challenge.lean, with no other axioms. On 23 December 2026 a local run of `lake comparator`, with Lean's kernel, con-ron and NanoDa replaying the proof, accepted both theorems. That run is not Palomar's own verification. The [licence](LICENSE) is Apache-2.0.

## Who did what

Tomasz Hoogendijk chose this problem from an AI-generated shortlist, directed the project and decided to publish the result. Claude (Anthropic) proposed the problem while scouting, with this direction as a fallback. ChatGPT (OpenAI) found the proof. An independent Claude reading found no gap, and Claude wrote the Lean proof, this package and this page.
