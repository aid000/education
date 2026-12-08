/-
  Myproofs.lean — C3 "Proofs & Structures" capstone baseline.

  COMPILED AND VERIFIED 2026-12-07:
    Lean   4.36.0
    Mathlib fc4f59e577feb1a4956671bc04ac18aaaf8cd842  (tag v4.36.0)
    lake build -> success;  lake env lean Myproofs.lean -> no errors
    #print axioms reports only propext, Classical.choice, Quot.sound

  Build:
      lake exe cache get          -- prebuilt Mathlib; skipping this costs hours
      lake build
      lake env lean Myproofs.lean

  Rules for your submitted version:
    * no `sorry` anywhere in a passing build;
    * `#print axioms <name>` should list only the three standard axioms —
      anything else means you introduced an assumption.
-/
import Mathlib.Tactic

namespace Myproofs

/-- An odd integer has an odd square. -/
theorem odd_sq_of_odd {n : ℤ} (h : ∃ k, n = 2 * k + 1) :
    ∃ m, n ^ 2 = 2 * m + 1 := by
  obtain ⟨k, hk⟩ := h
  refine ⟨2 * k * (k + 1), ?_⟩
  rw [hk]
  ring

/-- An even integer has an even square. -/
theorem even_sq_of_even {n : ℤ} (h : ∃ k, n = 2 * k) :
    ∃ m, n ^ 2 = 2 * m := by
  obtain ⟨k, hk⟩ := h
  refine ⟨2 * k * k, ?_⟩
  rw [hk]
  ring

/-- The converse: an odd square forces an odd root.

    Proved by contraposition. Note `Int.even_or_odd`, not `Nat.even_or_odd` —
    the statement is over ℤ. And note `ring_nf` before `omega`: omega is
    linear arithmetic and will not expand `(k + k) ^ 2` for you. -/
theorem odd_of_odd_sq {n : ℤ} (h : Odd (n ^ 2)) : Odd n := by
  rcases Int.even_or_odd n with he | ho
  · exfalso
    obtain ⟨k, hk⟩ := he
    obtain ⟨m, hm⟩ := h
    subst hk
    ring_nf at hm
    omega
  · exact ho

/-- `Odd (n ^ 2) ↔ Odd n` over ℤ, from the two directions above. -/
theorem odd_sq_iff {n : ℤ} : Odd (n ^ 2) ↔ Odd n :=
  ⟨odd_of_odd_sq, fun h => by
    obtain ⟨k, hk⟩ := h
    exact ⟨2 * k * (k + 1), by rw [hk]; ring⟩⟩

end Myproofs
