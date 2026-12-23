# Sums and differences of one set: an exponent below 4/3

For every finite set $A$ with at least two elements in an abelian group,

```math
\boxed{\lvert A-A\rvert\le\lvert A+A\rvert^{4/3-1/912}}.
```

Here $A+A$ is the set of all sums $a+b$ and $A-A$ the set of all differences $a-b$ with $a,b\in A$. For example, $A=\lbrace 0,1,3\rbrace$ has six sums and seven differences. The exponent is $4/3-1/912=405/304\approx1.33224$. Freiman and Pigarev proved the bound with exponent $4/3$ in 1973. The reverse direction, $\lvert A+A\rvert\le\lvert A-A\rvert^{4/3-106/66495}$, is proved in the folder [freiman-pigarev-reverse](https://github.com/TomaszHoogendijk/lean-proofs/tree/main/freiman-pigarev-reverse) of lean-proofs.

For finite nonempty sets of integers, the least exponent that always works is constant 3e of [Tao's list of optimization constants](https://teorth.github.io/optimizationproblems/constants/3e.html), Problem 6.43 of [arXiv 2511.02864](https://arxiv.org/abs/2511.02864). On 23 December 2026 the list gives $4/3$ as the best upper bound and about $1.2726$ as the best lower bound. This package proves $1\le C_{3e}\le4/3-1/912\lt 4/3$.

**Prior work.** The exponent $4/3$ is due to G. A. Freiman and V. P. Pigarev, *The relation between the invariants R and T* (Russian), Kalinin. Gos. Univ., Moscow, 1973, pp. 172–174. Tao's list spells the second name Pigaev. Ruzsa's triangle inequality gives the weaker exponent $3/2$. The proof here works with Shannon entropy and conditionally independent copies, as in the entropy method for two sets of [Kleinwaks](https://hexagonmath.org/2610.00135v1) and [Tomar](https://hexagonmath.org/2611.00469v1) and the copies of [Katz and Tao (1999)](https://arxiv.org/abs/math/9906097). The two-set bounds do not go below $4/3$ for one set. As far as I know, this result is new. A search on 23 December 2026 of Tao's list and its pull requests, arXiv, Zenodo, Palomar and GitHub found no upper bound below $4/3$ for this question.

**Status.** Lean checks every step of the proof. Apart from Lean, the proof has been read only by AI. No human mathematician has checked it yet.

## How the proof works

Write $n=\lvert A\rvert$. Two classical facts give the exponent $4/3$: there are at most $n^2$ differences, and $n\lvert A-A\rvert\le\lvert A+A\rvert^2$. Both are close to equality only when $A$ has about $n^2$ differences and about $n^{3/2}$ sums, so the proof has to rule out such sets.

It takes one pair $(a,b)$ for each difference, picks one of these pairs at random and builds conditionally independent copies of it. One collision between two equal sums gives a random translation that takes the sum of a random pair to another sum. Near the exponent $4/3$, this translation would have entropy about $\log n$ or more while revealing very little about the sum. A "translated square" inequality shows that this is impossible. The written proof is in [PROOF.md](PROOF.md).

## The Lean package

[Challenge.lean](Challenge.lean) states the two theorems with deliberate `sorry` placeholders. It imports only Mathlib and repeats the two definitions it needs: `IsAdmissible3e` and `C_3e`.

| Theorem | Statement |
|---|---|
| `FP.main_theorem` | The bound above for every finite set with at least two elements in any type with `AddCommGroup` and `DecidableEq` |
| `FP.C_3e_bounds` | $1\le C_{3e}\le4/3-1/912\lt 4/3$, with `C_3e` defined as on Tao's list |

[Solution.lean](Solution.lean) proves both from the development in [FreimanPigarev](FreimanPigarev). [comparator.json](comparator.json) names the two theorems and allows only the axioms `propext`, `Quot.sound` and `Classical.choice`. There is no `sorry` outside Challenge.lean and no `native_decide`.

The same proof, without Lean's module system, is in the folder [freiman-pigarev](https://github.com/TomaszHoogendijk/lean-proofs/tree/main/freiman-pigarev) of lean-proofs, with a table of its files. This package adds the module headers, moves the two theorems from `Main.lean` to Solution.lean and states the first one directly, for groups in every universe. The proofs are otherwise unchanged. The generated files SquareIneq.lean and CollisionIneq.lean come from the scripts in [scripts](scripts): `python3 scripts/gen_square.py FreimanPigarev/SquareIneq.lean` and `python3 scripts/gen_collision.py FreimanPigarev/CollisionIneq.lean` reproduce them byte for byte. The scripts need not be trusted, because Lean checks every row.

## Checking the proof

The package pins Lean and Mathlib 4.37.1. In this folder, run

```sh
lake exe cache get
lake build
lake comparator
```

`lake build` checks the proof. `lake comparator`, which needs Linux with bubblewrap, checks that Solution.lean proves exactly the statements of Challenge.lean, with no other axioms. On 23 December 2026 a local run of `lake comparator`, with Lean's kernel, con-ron and NanoDa replaying the proof, accepted both theorems. That run is not Palomar's own verification. The [licence](LICENSE) is Apache-2.0.

## Who did what

Tomasz Hoogendijk chose this problem from an AI-generated shortlist, directed the project and decided to publish the result. Claude (Anthropic) proposed the problem while scouting. ChatGPT (OpenAI) found the proof. Claude checked it by hand, a second, independent Claude reading also found no gap, and Claude wrote the Lean proof, this package and this page.
