/-
  Myproofs.lean — C3 capstone baseline module.

  Pinned to Lean 4 v4.24.0 with Mathlib v4.24.0 (see `lean-toolchain` and
  `lakefile.toml` beside this file).

  Build:
      lake exe cache get          -- prebuilt Mathlib; skipping this costs hours
      lake build                  -- builds the imported library
      lake env lean Myproofs.lean -- checks this module on its own

  NOT COMPILED IN THE AUTHORING ENVIRONMENT. This repository has no Lean
  toolchain, so the statements below are a starting shape, not a verified
  session. Part of the capstone is making them compile on your pin and
  recording what you had to change — Mathlib lemma names and tactic
  behaviour move between releases.

  Two rules for the submitted version:
    * no `sorry` anywhere in a passing build;
    * `#print axioms <name>` for each theorem should list only the three
      standard axioms (propext, Classical.choice, Quot.sound) — anything
      else means you introduced an assumption.
-/
import Mathlib.Tactic

namespace Myproofs

/-- An odd natural number has an odd square. -/
theorem odd_sq_of_odd {n : ℕ} (h : Odd n) : Odd (n ^ 2) := by
  obtain ⟨k, hk⟩ := h
  exact ⟨2 * k ^ 2 + 2 * k, by subst hk; ring⟩

/-- The converse: an odd square forces an odd root.

    This is the direction the lecture left as a comment. Prove it by
    contraposition — if `n` is even then `n ^ 2` is even — rather than by
    handing `(2 * k + 1) ^ 2` straight to `omega`, which is linear
    arithmetic and will not expand a square for you. Normalise with `ring`
    or `ring_nf` first, so that what reaches `omega` is linear in `k`. -/
theorem odd_of_odd_sq {n : ℕ} (h : Odd (n ^ 2)) : Odd n := by
  rcases Nat.even_or_odd n with he | ho
  · exfalso
    obtain ⟨k, hk⟩ := he
    obtain ⟨m, hm⟩ := h
    subst hk
    -- after `ring_nf` both sides are polynomial in k and m; the parity
    -- contradiction that remains is the part `omega` can actually see.
    ring_nf at hm
    omega
  · exact ho

/-- `Odd (n ^ 2) ↔ Odd n`, assembled from the two directions above. -/
theorem odd_sq_iff {n : ℕ} : Odd (n ^ 2) ↔ Odd n :=
  ⟨odd_of_odd_sq, odd_sq_of_odd⟩

end Myproofs
