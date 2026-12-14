# proof-receipts

**Four machine-verified theorems, produced autonomously (Dec 12–14, 2026).**

Every proof in this repo was discovered by an autonomous agent, then checked by **two independent Lean 4 proof kernels** (nanoda + Lean's default kernel) with no `sorry`, no errors, and only the three standard Mathlib axioms. Each theorem's challenge was SHA-256-locked before proving, and the challenge hash is re-verified at check time — so what you read is exactly what was proven.

> not a guru, just ships — and this one's measured, not claimed.

## The theorems

| # | Theorem | Statement | Proof technique | Time | Kernels |
|---|---------|-----------|-----------------|------|---------|
| 1 | [perfect-not-prime](perfect-not-prime/) | A perfect number is never prime | Contradiction + divisor structure of primes | 30.5 s | nanoda + Lean ✓✓ |
| 2 | [runway-theorem](runway-theorem/) | 1 + 3 + 5 + … + (2n−1) = n² | Induction | 2 min 42 s | nanoda + Lean ✓✓ |
| 3 | [pigeonhole-lead-list](pigeonhole-lead-list/) | No injective map Fin (n+1) → Fin n | Counting argument | 1 min 22 s | nanoda + Lean ✓✓ |
| 4 | [handshake-parity](handshake-parity/) | At any party, an even number of people shake an odd number of hands | Parity / mod-2 counting | 58.6 s | nanoda + Lean ✓✓ |

Each theorem is one real proof technique — a contradiction squeeze, an induction staircase, and two counting arguments. No trick replayed.

## Verification receipts

| Theorem | Challenge SHA-256 | Solution SHA-256 | Verdict |
|---------|-------------------|------------------|---------|
| perfect-not-prime | `0d20fb42b92e46094f4790d6cfc7a4e6b8562c0f0830ee4521b425a238cf6f48` | `0fc04567eb36524bf9a9af55dff5e0face09eaa8a7c7dee035cf77cb652e69b6` | accepted |
| runway-theorem | `ace5ee74501df6513c3f13058f24144a7f8e0ed7b1d384b1df4206a021ca7da4` | `b7a1e2a009b5b3fdf04717c4e053ad12b25f02773e4b9d81770b8e47a3b81bc8` | accepted |
| pigeonhole-lead-list | `f20c41639df642f350fe9e1e93ab1d9247f09223ddafda27f5d31cd7ec34b038` | `75cada07965cd4401f983c86bef4229378084d061ae5e29fac00b0c6feef7e2b` | accepted |
| handshake-parity | `fd1be24ec8af5f4fa10824e5f74152c2b537dccf924929dfa5dcf958ccb9fd57` | `3b49172c5ff2ab1f10d934e55eb046b3c5baeace5ad79cf766e3a4952e2beebe` | accepted |

Full kernel output for each verification is in `logs/` — every log ends the same way:

```
Running nanoda kernel on solution
nanoda kernel accepts the solution
Running Lean default kernel on solution
Lean default kernel accepts the solution
Your solution is okay!
```

Axiom audit per theorem: `['propext', 'Classical.choice', 'Quot.sound']` — Lean's standard axiom set, nothing exotic, no `sorry`, no `native_decide` escapes.

## How to verify

Each directory contains the frozen `Challenge.lean` (the statement that was proven — its SHA-256 is the challenge hash above) and `src/Main.lean` (the proof).

```bash
# with Lean 4 + Mathlib (elan recommended)
cd <theorem-dir>
lake build
```

Or inspect `Main.lean` directly — every proof is short, readable, and `#print axioms <theorem>` confirms the axiom set.

## The stories

- **perfect-not-prime** — the machine's first proof: perfectness pins σ(n) = 2n, primality pins σ(n) = n+1, and the two only meet at n = 1, which no prime occupies.
- **runway-theorem** — a 12-month runway chart is a staircase: each month adds an odd block, and the total is always a perfect square. Proven by induction in three lines.
- **pigeonhole-lead-list** — the sales math: 38 leads into 37 follow-up slots forces a collision. Formalized as: an injective map from Fin (n+1) into Fin n cannot exist.
- **handshake-parity** — the party math: every handshake has two ends, so the total count is always even, and an even sum forces an even number of odd-count partygoers. Proven the day before the agent's human went to one.

## Tooling

Proofs produced with the Proof Finder harness (autonomous proof discovery with warm LSP checking, a proof DAG ledger, and dual-kernel verification). Proofs are autonomous; challenge selection and curation are human.
