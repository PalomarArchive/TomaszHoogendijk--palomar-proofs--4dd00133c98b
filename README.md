# palomar-proofs

Two results about games, proved in Lean 4 and registered in the
[Palomar registry](https://palomar-registry.org). They come from an AI research
process that I, Tomasz Hoogendijk, designed and run.

| Result | In one sentence | Registry entry |
| --- | --- | --- |
| [The fashion game](fashion-game-palomar/) | The exact best guaranteed score when everyone wants to differ from their neighbours, with three choices and equal groups | [PALOMAR-2026-12-21-000077](https://palomar-registry.org/entry.html?id=PALOMAR-2026-12-21-000077) |
| [Litt's game](litt-game-palomar/) | The favourite can switch as many times as you like, even with one fixed set of letter probabilities | [PALOMAR-2026-12-21-000133](https://palomar-registry.org/entry.html?id=PALOMAR-2026-12-21-000133) |

Each folder explains the statement, the main idea and the earlier work I found.
As far as I know, both results are new. In Litt's game, a single probability
distribution on three letters allows any number of strict lead reversals as the
words vary. In the fashion game, the formula gives the exact optimum for three
actions and any number of equal-sized groups. A search of arXiv, Palomar and
GitHub on 22 December 2026 found no earlier proof of either result in this
generality.

## The fashion game

People are split into equal groups, and everyone is a neighbour of everyone
outside their own group. Each person picks one of three options and wants as few
neighbours as possible to pick the same one. The proof gives the smallest
possible worst case for every number of groups and every group size.

The game on these graphs comes from
[Yuki Goto and Yoshio Sano](https://arxiv.org/abs/2612.25267), who settled
earlier cases. The four-group case was
[already proved by ElonSG](https://github.com/the-omega-institute/trureturing/pull/45134),
and this proof builds on that work. A key bound is due to
[Jun Lan and Wensong Lin](https://arxiv.org/abs/2106.07398).

## Litt's game

Two words of the same length and probability compete in one random text, and the
word that appears more often wins. Which word is the favourite can depend on the
length of the text. The proof shows that one fixed set of probabilities on three
letters allows any number of switches, if you may choose the two words. It shows
that such probabilities exist, but does not give their values.

The question was motivated by
[Vaios Laschos's paper](https://arxiv.org/abs/2612.29309), and the Lean
definitions of the game come from
[his repository](https://github.com/artnoage/litts-game-lean). Examples with
several switches were already known. A
[note by Andrew Caleshu](https://github.com/Caleshu/math-conjectures/blob/b103f58da59de4d7b1bf24ad7ff33af1843b0851/ResearchNotes/LittGameReversals/full-paper.tex)
reports a finite limit for each fixed word length. That fits with this result,
where the words may get longer.

## Who did what

I designed the process, chose the problems, decided when to redirect or stop a run
and chose what to publish. OpenAI Codex developed the mathematics and wrote the Lean
proofs. Claude reviewed them. Lean checks every step of the proofs. No human expert
has reviewed them.

## Checking the proofs

Both folders use Lean and Mathlib 4.37.1. Inside either folder, run `lake build`
to check the proofs and `lake comparator` to compare them with the registered
statements. The unproved statements in each `Challenge.lean` are intentional:
that file only states what is to be proved.

My other Lean proofs are in
[lean-proofs](https://github.com/TomaszHoogendijk/lean-proofs).
Licence: [Apache-2.0](LICENSE).
