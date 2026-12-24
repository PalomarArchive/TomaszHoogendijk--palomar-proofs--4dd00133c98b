# The four-slope Katz–Tao constant is below 7/4

Let $A$ and $B$ be finite sets in an abelian group and $E\subseteq A\times B$ a set of pairs. Write $A\stackrel{E}{-}B$ for the set of differences $a-b$ over the pairs $(a,b)\in E$, and in the same way $A\stackrel{E}{+}B$ for the sums $a+b$ and $A\stackrel{E}{+}2B$ for the values $a+2b$. Katz and Tao proved in 1999 that

```math
\lvert A\stackrel{E}{-}B\rvert\le\max\left(\lvert A\rvert,\lvert B\rvert,\lvert A\stackrel{E}{+}B\rvert,\lvert A\stackrel{E}{+}2B\rvert\right)^{7/4}.
```

This package proves, in every abelian group,

```math
\boxed{\lvert A\stackrel{E}{-}B\rvert^{224}\le\lvert A\rvert^{108}\,\lvert B\rvert^{116}\,\lvert A\stackrel{E}{+}B\rvert^{109}\,\lvert A\stackrel{E}{+}2B\rvert^{58}},
```

and hence the bound above with exponent $391/224=7/4-1/224\approx1.74554$ in place of $7/4$.

For finite sets of real numbers, the least exponent that always works is constant 3c, $\mathrm{SD}(\lbrace0,1,2,\infty\rbrace;-1)$, of [Tao's list of optimization constants](https://teorth.github.io/optimizationproblems/constants/3c.html). It is part of Problem 6.30 of [arXiv 2511.02864](https://arxiv.org/abs/2511.02864) and comes from the arithmetic approach to the Kakeya problem. When this proof was first published, on 23 December 2026 at 15:31 CET, the list gave $7/4$ as the best upper bound. The best lower bound I know of is $1.699226$, by [Xin Xu](https://github.com/xinxuxin/c3c-four-slope) (22 December 2026). This package proves $1\le C_{3c}\le391/224\lt 7/4$.

**Prior work.** The exponent $7/4$ is due to [Katz and Tao (1999)](https://arxiv.org/abs/math/9906097), and the four starting pairs of the proof here come from their Section 4. Several people worked on this constant in December 2026, and before this proof none of them had gone below $7/4$ in general. [Justin Bronder](https://github.com/Aargau/katz-tao-four-slope) showed that no single finitely supported random pair reaches $7/4$. [Lluis Eriksson](https://airr.science/papers/ARR-2026-0A6RKD7CYT9H7REA/) showed that one class of entropy arguments cannot go below $7/4$, went below it when a fifth slope is added ($185/106$), and proved a saving that shrinks as the sets grow. [Xin Xu](https://github.com/xinxuxin/c3c-four-slope) proved in Lean a constant-factor saving for sets, $2^{-1/500000}$, and the exponent $292/171$ for integer pairs under extra hypotheses. [Eric Li's](https://github.com/ericlisg/sum-difference-exponents-lean) proof of Tao's conjecture on rational complexity gives an exponent below $2$ for any number of slopes, which for these four slopes stays well above $7/4$. On the evening of 23 December 2026, a few hours after this proof appeared in [lean-proofs](https://github.com/TomaszHoogendijk/lean-proofs/tree/main/katz-tao-four-slopes), [Mark Watson](https://github.com/mkwatson/four-slope-below-7-4) began to publish weaker exponents for real numbers with separate Lean proofs. The first was $7446/4255\approx1.7499$, and several improvements followed. The proof here uses an idea from Bronder's Theorem 7.2(ii), and its reduction in Section 5 also appears in [Rahim Iqbal's three-slope proof](https://github.com/abdulrahimiqbal/verified-world-records/blob/00d4e4acac99c86358b61959a5b7b0019b10a453/examples/c3b_katz_tao/PROOF.md). As far as I know, this result is new. Searches on 23 December 2026 of Tao's list and its pull requests, arXiv, Zenodo, Palomar, GitHub and MathOverflow found no upper bound below $7/4$ for this constant besides Watson's.

**Status.** Lean checks the bound for sets, and the entropy inequality behind it for pairs in which $X-Y$ determines $(X,Y)$. The extension of the entropy inequality to all pairs, at the start of Section 5 of [PROOF.md](PROOF.md), is proved on paper only. The bound for sets does not need it. Apart from Lean, the proof has been read only by AI. No human mathematician has checked it yet.

## How the proof works

The proof works with Shannon entropy. A random pair $(X,Y)$ stands for a random element of $E$, and $H(X-Y)$ for the logarithm of the number of differences. Following Katz and Tao, the proof draws conditionally independent copies of the pair. It then adds a stationary random walk of seven steps built from the same conditional law, and bounds two consecutive steps of the walk together. That gives

```math
224H(X-Y)\le108H(X)+116H(Y)+109H(X+Y)+58H(X+2Y)
```

whenever $X-Y$ determines $(X,Y)$. Taking the uniform law on one pair for each difference turns this into the bound for sets. Every inequality used is listed, with integer weights, in a certificate of 139 rows. The written proof is in [PROOF.md](PROOF.md).

## The Lean package

[Challenge.lean](Challenge.lean) states the result as three theorems with deliberate `sorry` placeholders. It imports only Mathlib and repeats the five definitions it needs: `graphDiff`, `graphSum`, `graphSum2`, `IsAdmissible3c` and `C_3c`.

| Theorem | Statement |
|---|---|
| `KT.weighted_bound` | The inequality above with exponents 224, 108, 116, 109 and 58, for finite sets in any type with `AddCommGroup` and `DecidableEq` |
| `KT.max_bound` | The bound with exponent $391/224$ in place of $7/4$, for the same sets |
| `KT.C_3c_bounds` | $1\le C_{3c}\le391/224\lt 7/4$, with `C_3c` defined as on Tao's list for finite sets of reals |

[Solution.lean](Solution.lean) proves them from the development in [KatzTaoFourSlopes](KatzTaoFourSlopes). [comparator.json](comparator.json) names the three theorems and allows only the axioms `propext`, `Quot.sound` and `Classical.choice`. There is no `sorry` outside Challenge.lean and no `native_decide`.

The same proof, without Lean's module system, is in the folder [katz-tao-four-slopes](https://github.com/TomaszHoogendijk/lean-proofs/tree/main/katz-tao-four-slopes) of lean-proofs, with a table of its files. This package adds the module headers, moves the theorem from `Main.lean` to Solution.lean and splits it into three theorems, stated directly for groups in every universe. The proofs are otherwise unchanged. The generated files come from the certificate [scripts/certificate-391.json](scripts/certificate-391.json) and the table of linear forms in [scripts/names.py](scripts/names.py): `python3 scripts/gen_cert.py scripts/certificate-391.json KatzTaoFourSlopes/Cert391.lean` and `python3 scripts/gen_names.py KatzTaoFourSlopes/Names.lean` reproduce them byte for byte. The scripts need not be trusted, because Lean checks every row.

## Checking the proof

The package pins Lean and Mathlib 4.37.1. In this folder, run

```sh
lake exe cache get
lake build
lake comparator
```

`lake build` checks the proof. `lake comparator`, which needs Linux with bubblewrap, checks that Solution.lean proves exactly the statements of Challenge.lean, with no other axioms. On 23 December 2026 a local run of `lake comparator`, with Lean's kernel, con-ron and NanoDa replaying the proof, accepted the three theorems. That run is not Palomar's own verification. Most of the build is `Cert391.lean`, which needs up to 9 GB of memory. The [licence](LICENSE) is Apache-2.0.

## Who did what

Tomasz Hoogendijk chose this problem from an AI-generated shortlist, directed the project and decided to publish the result. Claude (Anthropic) proposed the problem while scouting. ChatGPT (OpenAI) found the proof and wrote the certificate. A separate Claude reading checked the proof line by line and by replaying the certificate, and Claude wrote the Lean proof, the generators, this package and this page.
