# Cross-review — Math C4 (Real Analysis) and C5 (Abstract Algebra)

Reviewer: Claude (built C1–C3, C8). Subject: Grok's `academy/math/c4-real-analysis`
and `academy/math/c5-abstract-algebra`. Date: 2026-12-06.
**No C4/C5 file was edited.** This document is the only output.

## Scope and method

What was actually run, not just read:

- Every lecture's prose, proof and worked example read in full; every printed numeric
  check recomputed (`√2` bisection, `(1+1/n)^n`, the telescoping comparison, Darboux
  sums for `x²`, the Weierstrass partial sums, the `ℤ/12ℤ` subgroup census, the
  `F₈` power table, the order-21 element count, …).
- All **100 lecture quiz questions** and both **25-question finals** extracted and
  checked stem-by-stem against their keys and explanations.
- All **20 hands-on Python snippets** extracted and executed (Python 3.11,
  numpy 1.23.5, sympy 1.14.0, mpmath 1.3.0; matplotlib under `MPLBACKEND=Agg`).
  Every printed number matches the lecture text.
- All **20 inline SVG figures** extracted, CSS custom properties resolved, rasterised
  with `qlmanage -t -s 1200` against a dashed viewBox frame, and **looked at**.
- `python3 tools/qc-course.py math/c4-real-analysis` and `…/c5-abstract-algebra`:
  both **PASS**.
- Link check over both courses (hrefs + in-page `#anchor` targets): **0 broken**.
- Six specific maths claims verified computationally in SymPy rather than by eye
  (A₅ conjugacy, the five-transposition product, the S₃ coset computation, S₄
  conjugacy-class ordering, the Newton-iteration identity, the ε-δ numbers).

**Headline:** the two courses are in good shape — format-conformant, well-balanced
answer keys, runnable code, mathematically sound in the overwhelming majority.
There is **1 critical** error, **11 major** items and **13 minor** ones below.

---

# C4 — Real Analysis

## L01 — The Completeness Axiom

**minor · figure, interval label off by one.** The nested-interval figure draws
`I1 = [1,2]`, `I2 = [1,1.5]`, `I3 = [1.25,1.5]` and then a gold box at
`[1.40625, 1.4375]` labelled **`I5`**. Under the figure's own indexing
(`Iₖ` = after `k−1` bisections) that interval is `I6`, and `I4` is silently skipped.
The caption ("after five steps") is right; the label is not.
*Fix:* relabel the gold box `I6`, or add a faint `I4`/`I5` pair, or add an
ellipsis row between `I3` and the gold box.

Everything else in L01 checks out: the `sup S` existence proof (both `h` choices are
correct), `1.4² = 1.96`, `1.42² = 2.0164`, and the five-bisection interval.

## L02 — Sequences and Limits

No defects. The binomial argument, `a₅ = 2.48832`, `a₁₀ ≈ 2.5937`,
`a₁₀₀₀₀ ≈ 2.7181459` (within `1.4 × 10⁻⁴` of `e`) all recompute exactly.
Figure (ε-band, N line, early terms outside) is correct and legible.

## L03 — Cauchy Sequences & Bolzano–Weierstrass

**major · worked example, wrong identity.** The lecture writes

> `aₙ − aₙ₊₁ = (aₙ − √2)² / (2 aₙ) ≥ 0 with the error squaring at each step`

That is false. The right-hand side is the **error after the step**, not the step size:

- correct: `aₙ₊₁ − √2 = (aₙ − √2)² / (2 aₙ)`
- actual: `aₙ − aₙ₊₁ = (aₙ² − 2)/(2aₙ) = (aₙ − √2)(aₙ + √2)/(2aₙ)`

Numerically at `n = 2` (`a₂ = 1.5`): LHS `= 2.451 × 10⁻³`, RHS `= 2.124 × 10⁻⁶`.
The RHS is exactly `a₃ − √2`. Three orders of magnitude apart.
*Fix:* change the sentence to `aₙ₊₁ − √2 = (aₙ − √2)²/(2aₙ)` — which is also the
identity that actually justifies "the error squaring at each step" — and separately
note `aₙ` is decreasing for `n ≥ 2` because `aₙ² ≥ 2`.

**major · figure, text clipped outside the viewBox.** In
`<svg viewBox="0 0 640 250">` the legend is
`<text x="400" … text-anchor="start">sequence (dots); subsequence in I3 (rings)</text>`.
42 characters at `font-size="12"` starting at `x=400` runs past `x=640`; the
rasterised figure reads `…subsequence in I3 (rin`. `qc-course.py`'s overflow check
does not catch it.
*Fix:* `x="340"`, or `text-anchor="end" x="620"`, or shorten to
`dots: sequence · rings: subsequence`.

**minor · over-strong equivalence.** §3.4 opens "For **an ordered field**, the
following are equivalent", then lists lub, nested-intervals-with-lengths→0, monotone
convergence, Cauchy completeness, Bolzano–Weierstrass. Items 2 and 4 are equivalent
to lub only in the presence of the Archimedean property — the Levi-Civita field is
Cauchy complete and not Dedekind complete.
*Fix:* one word. "For an **Archimedean** ordered field, the following are
equivalent", or simply "For ℝ, these five statements are interchangeable."
(The L03 Q4 quiz item scopes itself to ℝ, so it needs no change.)

**minor · figure, subsequence placement.** All three ringed points sit inside `I3`.
The bisection argument picks one term from each nested interval; drawing one ring in
`I1`, one in `I2`, one in `I3` would teach the construction rather than the result.

Quiz: all five correct. Numeric check `a₃ = 17/12 ≈ 1.4167` ✓.

## L04 — Infinite Series

**major · the figure contradicts its own caption.** Caption: *"Harmonic keeps
climbing like ln n — **no horizontal asymptote**."* The gold "harmonic" curve in the
drawing flattens out and terminates on the dashed `2` line, level with the geometric
series' asymptote. Rendered, it reads as a third convergent series. This is the one
figure in the two courses that teaches the opposite of what it says.
*Fix:* let the harmonic curve exit through the **top edge** of the plot (or past the
`2` line with an upward arrowhead) and drop the dashed-line crossing, so no asymptote
is suggested.

**minor · label collision.** The `p = 2` label is drawn on top of the dashed `π²/6`
line and is overprinted by the magenta geometric curve. Move it left, or below the
line.

Worked example is exact: `1/2 + 1/6 + 1/12 + 1/20 = 0.8 = 1 − 1/5`;
`s₁₀₀₀₀ ≈ 1.644834` vs `π²/6 ≈ 1.644934`; tail bound `∫₁₀₀₀₀^∞ x⁻² dx = 10⁻⁴` ✓.
Quiz: all five correct.

## L05 — Continuity and Uniform Continuity

**minor · the numeric illustration does not illustrate what it claims.** The example
ends:

> `If you skip the min(1, ·) restriction and try a point as far as x = 3 + ε = 3.1,
> you get |x² − 9| = 0.61, which overshoots ε = 0.1`

With `ε = 0.1` the chosen `δ = min(1, ε/7) = 1/70 ≈ 0.0143`; `x = 3.1` is not within
`ε/7` either, so dropping the `min(1, ·)` is not what lets you reach `3.1`. The
sentence silently swaps `δ = ε/7` for `δ = ε`. Worse, with `ε = 0.1` the `min(1,·)`
clause is *inactive* — it cannot be illustrated at this `ε` at all.
*Fix:* illustrate with a large `ε`. "Take `ε = 70`. Then `ε/7 = 10`, and without the
`min(1,·)` you would allow `x = 13`, where `|x² − 9| = 160 ≫ 70`. The cap `δ ≤ 1` is
what keeps `|x + 3| < 7` true."

**minor · the parabola is drawn concave.** The path is
`M60,218 Q200,200 320,140 Q420,80 560,30`; the second quadratic's control point makes
the curve rise steeply to `x ≈ 420` and then flatten, so the stretch labelled `y = x²`
is visibly concave at the right. A student eyeballing convexity is misled.
*Fix:* sample the function — e.g. a `polyline` through `x² ` at five points, or
`M60,218 Q320,185 450,115 Q530,70 560,30`.

The ε-δ figure is otherwise correct: the image of the δ-strip really does sit inside
the ε-band. Worked example arithmetic (`δ = min(1, ε/7)`, `x = 3.01 → 9.0601`) ✓.
Quiz: all five correct.

## L06 — Differentiation and the MVT

No mathematical defects. Chord slope `1/3`, `c = 9/4`, and the `[4,9]` companion
`c = 25/4` are all exact, and the figure's tangent (slope `−0.150`) and chord
(slope `−0.1458`) really are parallel to within 3%, with the tangent touching the
curve at `x = 280 ↔ 9/4`.

**minor · the figure is too flat to show its own point.** `√x` over `[1,4]` is drawn
with a 70 px vertical rise over a 164 px axis, so the curve, the chord and the tangent
are three nearly coincident near-straight lines. Exaggerate the vertical scale (or
plot `√x` on `[0,4]`) so "tangent parallel to chord" is visible.

Quiz: all five correct, including the Cauchy-MVT form of L'Hôpital.

## L07 — The Riemann Integral

**major · the figure legend names a colour that is not in the figure.** In-figure
legend: `lower (green fill)` — rendered in fuchsia, because the rectangles are
`fill="rgba(217,70,239,.18)" stroke="#d946ef"`. The HTML caption repeats it:
*"Green rectangles are lower sums."* Nothing in the figure is green.
*Fix:* either restyle the lower rectangles to `#34d399` (the track's green, already
used in L01/L03), or change both the legend and the caption to "violet fill".

**major · the first lower rectangle has the wrong height.** Lower sums use left
endpoints and `f(0) = 0`, so the rectangle over `[0, 1/4]` must be degenerate. It is
drawn `height="9"` — against the figure's own scale of `155 px = 1`, that is a height
of `0.058`. The remaining three lower rectangles are correct (they are the upper
heights shifted one place). As drawn, `U − L = 0.2355` rather than the `1/4` the
caption states.
*Fix:* `<rect x="80" y="210" width="110" height="0" …>` — or drop that rectangle and
let the baseline stand in for it.

**minor · the upper heights are eyeballed, not sampled.** Drawn `18, 45, 91, 155`
against the true `9.7, 38.8, 87.2, 155`; the first is nearly double what `f(1/4)`
should be. Visible as a kink where the magenta curve leaves the first bar.

**major · institution leak.** §"Where this is heading" ends:
*"the Riemann integral is the one FTC talks about in **MA 441 / 18.100**."*
Those are a Stevens and an MIT course number. CLAUDE.md: *"No named institutions or
companies in content (books are fine)."*
*Fix:* delete `in MA 441 / 18.100` (the sentence reads fine without it).

Worked example is exact and nicely done: `Uₙ = 1/3 + 1/(2n) + 1/(6n²)`,
`Lₙ = 1/3 − 1/(2n) + 1/(6n²)`, `Uₙ − Lₙ = 1/n`, and `U₄ = 0.46875`, `U₁₀ = 0.385`,
`U₁₀₀ = 0.33835` all recompute. Quiz: all five correct.

## L08 — Sequences of Functions

No defects. The best figure in C4 — the `xⁿ` family with the last-moment spike and
the filled dot at `(1,1)` is exactly right. `S(1) = π²/6 ≈ 1.64493`,
`S(−1) = −π²/12 ≈ −0.82247`, partial sum through `n = 100` `= 1.6349839` ✓.
Rudin Thm 7.17 and Abbott Thm 6.3.3 are both cited accurately (books are allowed).
Quiz: all five correct, including the honest "M-test does not apply to
`Σ (−1)ⁿ⁺¹xⁿ/n`, though the series is uniformly convergent anyway".

## L09 — Power Series

**minor · a garbled sentence in published text.**

> `which is why 1/(1 − x) has R = 1 even though the real function looks smooth at
> x = −1 (the pole is at x = 1, and also, complex, that's the whole story)`

The parenthetical is an unfinished edit.
*Fix:* `(the pole is at x = 1, at distance 1 from the centre — that is the whole story)`.

**major · institution leak (×2).** `"the 18.901-sized step from subsets of ℝ to
metric spaces"` in `.ext`, and `"the 18.901 taste"` in the next-up line. Same rule as
L07. *Fix:* "a first, topology-sized step" / "a first taste of point-set topology".

Figure, worked example (`R = 0` and `R = ∞`, with `1/(n+1)` at
`n = 5,10,20,50,100 → 0.167, 0.091, 0.048, 0.020, 0.010`) and quiz are all correct.

## L10 — Metric Spaces and a First Look at Topology

**major · institution named outright.** §10.1: *"This week is the track's 18.901 taste
of point-set topology — **MIT's Introduction to Topology**, folded into one lecture
rather than a course."* Plus a second `18.901` in the week-10 syllabus line.
*Fix:* "This week is a one-lecture taste of point-set topology, not a replacement for
a course in it." (`course.md` carries the same `18.901` in its As-built decisions —
that file is gitignored, so it is only a tidiness matter there.)

**major · the figure inverts the open/closed drawing convention it is teaching.**
Three panels: the **open ball** is drawn with a **solid** boundary circle, while the
**closed** strip ("closed in the plane if you include its edges", per the caption) is
drawn with a **dashed** boundary. Dashed = boundary excluded is the universal reading;
this is backwards on the one distinction the figure exists to make. Worse, the
"unbounded strip" is drawn as a finite rectangle with a top and a bottom edge — it is
visibly bounded.
*Fix:* dash the open ball's circle, make the strip's side edges solid, and run the
strip off the top and bottom of the viewBox (or terminate it in arrowheads) so the
word "unbounded" matches the picture.

**minor · `R^n` in the figure** where the prose uses `ℝⁿ`; the centre-dot label in
the open ball renders as an overlapping glyph.

Worked example (`W(0) = 2`, `W(1) = −2`, `ab = 3.5 ≥ 1` for Hardy, `b ≥ 13` for the
1872 bound, tail `2⁻⁹·2 = 1/256`) is correct throughout, including the warning not to
confuse `Σ(−a)ⁿ` with `−Σaⁿ`. Quiz: all five correct.

## C4 final exam

25 questions, keys `ADBCACDBDABCDACBDCADBACDB`, counts `A6 B6 C6 D7`.
**Every stem, key and explanation is correct.** Distractors are genuinely wrong and
the explanations name *why* (Q2 open vs closed nested intervals, Q6 "convergent ⇒
bounded is not BW", Q9 the `L = 1` trap, Q15 Thomae as the integrable-but-
discontinuous witness, Q17 Dirichlet vs Thomae kept straight). No issues found.

## C4 course page and project

**minor · prereq line.** `Prereq: Math C3 Proofs + AP Calc BC`. Per `PLAN.md §3H`
the dependency is `(C1 ∥ C2 ∥ C3) → (C4 ∥ C5)`, i.e. all three entry courses. C3 +
Calc BC really is enough for single-variable analysis, so this is defensible — but it
disagrees with the plan and with the specialization map a student will have just read.
*Fix:* "Prereq: Math C3 (Proofs); C1 Multivariable helpful" to mirror C5's phrasing.

**minor · `course.md` lacks the "Numbers to re-verify in a smoke-test" section** that
`c1-multivariable-calculus/course.md` and the other tracks carry. The unchecked
software smoke-test box is honest and correct; the numbers list is what makes it
actionable. (Internal note only — gitignored.)

---

# C5 — Abstract Algebra

## L01 — Groups and First Examples

No defects. The right-to-left convention is declared explicitly ("the convention in
this course (and in most algebra texts) is right-to-left: `(στ)(x) = σ(τ(x))`"), and
the hands-on block flags the two SymPy mismatches up front — *"SymPy labels {0,1,2}
rather than {1,2,3}, and multiplies left-to-right … the opposite of the textbook
convention used in the worked example."* That is exactly the right call and it is
repeated in L03 and L06. Worked example `στ = (1 3 2)`, `τσ = (1 2 3)` ✓; figure
(clockwise arrow `r = (1 2 3)`, vertical mirror `s = (2 3)`) ✓; quiz ✓.

## L02 — Subgroups and Cyclic Groups

No defects. `ord(g) = 12/gcd(g,12)`, the six subgroups, `φ(12) = 4` generators
`{1,5,7,11}`, and the twelve-residue listing for `⟨5⟩` all check. The subgroup-lattice
figure draws the complete, correct Hasse diagram (all seven covering edges).

**minor** — "`5·12 = 60 ≡ 0 (mod 12)` is true for any `g`" has its factors the wrong
way round (should read `12·5`), and `⟨1⟩` is written `<1>` in the figure while the
prose uses `⟨1⟩`.

## L03 — Cosets and Lagrange's Theorem

**major · `aH` and `Ha` are swapped.** §3.1:

> *"take `H = ⟨(1 2)⟩ = {e, (1 2)}` and `a = (1 3)`. Then
> `aH = {(1 3), (1 3 2)}` while `Ha = {(1 3), (1 2 3)}`."*

Under this course's own right-to-left convention:
`(1 3)(1 2)` sends `1↦2, 2↦3, 3↦1` = `(1 2 3)`, so `aH = {(1 3), (1 2 3)}`;
`(1 2)(1 3)` sends `1↦3, 3↦2, 2↦1` = `(1 3 2)`, so `Ha = {(1 3), (1 3 2)}`.
Both verified by direct evaluation. The lecture has them the wrong way round — and
this is the course's *first witness* that `aH ≠ Ha`, so it is the computation a
student will redo by hand.

Note that §3.2 of the same lecture computes `(1 2)H` correctly, and L04 computes
`(1 2)(1 3) = (1 3 2)` correctly. It is an isolated slip, not a convention problem.
*Fix:* swap the two sets.

Everything else in L03 is sound: the `aH = bH ⇔ a⁻¹b ∈ H` proof, the A₄ census
(`1 + 8 + 3 = 12`, no element of order 6, the index-2/squares argument), the ruler
analogy, the SymPy coset code (runs, prints the index-2 partition), the figure, and
all five quiz questions.

## L04 — Homomorphisms and the First Isomorphism Theorem

**🔴 critical · a false identity that contradicts the theorem stated one sentence
later.** §4.4 opens:

> *"The number of transpositions in such a factorization is not unique —
> `(1 2 3) = (1 3)(1 2) = (1 2)(2 3)(1 2)(1 3)(1 2)`, two factors or five — but the
> parity of that number is unique."*

Two problems:

1. The five-factor product is simply wrong. Evaluated right-to-left it equals
   **`(1 2)`**, not `(1 2 3)` (verified: `1↦2, 2↦1, 3↦3`).
2. Even if it had been typed correctly, **it could not exist**: five is odd and
   `(1 2 3)` is even. The very next sentence says *"an even permutation cannot also
   be a product of an odd number of transpositions."* So the example a student is
   asked to trust is a counterexample to the theorem it introduces. Anyone who
   actually multiplies it out — which is exactly what this course trains them to do —
   lands on a contradiction.

*Fix:* replace with a genuine even-length alternative. The shortest clean one with no
cancelling adjacent pair is

```
(1 2 3) = (1 3)(1 2) = (1 2)(1 3)(2 3)(1 2)        (two factors or four)
```

(verified right-to-left; five other 4-transposition factorisations exist if a
different one reads better).

**minor · stray brace.** `S n / A n ≅ {±1} ≅ C 2}` — the trailing `}` leaks into the
sentence. Visible in the rendered page.

The rest of L04 is correct: the sign homomorphism, `|Aₙ| = n!/2`, the signs-by-cycle-
type list, the `1 + 8 + 3 = 12` recount, the SymPy `signature()` snippet (runs,
prints `12 12`), the figure, and all five quiz questions.

## L05 — Normal Subgroups and Quotient Groups

No mathematical defects. `r s r⁻¹ = s r⁻² = s r²` is derived correctly from
`s r s⁻¹ = r⁻¹`, the index-2 argument for `⟨r⟩` is right, and the SymPy check
(`is_normal` → `True`/`False`, `r*s*~r == s` → `False`) runs and agrees.

**minor · figure legibility.** The `s` label sits exactly on the crossing of the two
dashed mirror lines and renders as an unreadable smudge. Move it to the left end of
the horizontal mirror.

## L06 — Group Actions

**major · a false statement about A₅.** §6.3 closes:

> *"two permutations in Sₙ are conjugate if and only if they have the same cycle type.
> That fails in Aₙ for some types (**a 5-cycle and its inverse need not be conjugate
> in A₅**), which is why we stated the criterion in Sₙ."*

A 5-cycle **is** conjugate to its inverse in A₅. `(2 5)(3 4)` is even and
`(2 5)(3 4)·(1 2 3 4 5)·(2 5)(3 4)⁻¹ = (1 5 4 3 2)`. Verified in SymPy: the A₅ class
of `(1 2 3 4 5)` has size 12 and contains its inverse. (Class sizes in A₅ are
`1, 12, 12, 15, 20`.)

The phenomenon the sentence is reaching for is real — the 24 five-cycles split into
**two** A₅-classes of 12 — but the witness is wrong.
*Fix:* *"That fails in Aₙ for some types: the 24 five-cycles of S₅ form a single
S₅-class but split into two A₅-classes of 12, so `(1 2 3 4 5)` and `(1 3 5 2 4)` are
conjugate in S₅ and not in A₅."* (Verified: `(1 3 5 2 4)` is not in the A₅-class of
`(1 2 3 4 5)`.)

**minor · unlabelled program output.** The snippet's first two lines print a bare `6`
and a bare list of six permutations. Everything else in both courses labels its output.
*Fix:* `print("class size:", len(cls))`.

**minor · the comment hard-codes an undocumented SymPy ordering.** The annotation
`# [1, 6, 3, 6, 8]` and the line-by-line gloss ("1 identity + 6 four-cycles + 3 double
transpositions + 6 transpositions + 8 three-cycles") depend on the order
`S4.conjugacy_classes()` happens to return. It is correct today — I checked each class
representative's cycle structure — but it is not part of SymPy's contract.
*Fix:* sort by a representative's cycle type, or print
`(len(c), sorted(c, key=str)[0])` pairs instead of a bare list.

Worked example (S₃ classes, `6 = 1 + 3 + 2`, both centralizer orders), figure, and
quiz are all correct.

## L07 — Sylow Theorems

No mathematical defects. The order-15 and order-21 classifications are exactly right,
including the `3 | (7 − 1)` criterion and the `1 + 6 + 14 = 21` element count. The
`n_p` helper (index of the normalizer, computed by conjugating the generators) is
correct, runs, and prints the stated numbers. The decision-tree figure's
`n₇ = 1 always (3 ≢ 1 mod 7)` and its order-15 footnote are both right.

**minor · the hands-on heading undersells the output.** *"Then print n₂, n₃ for cyclic
groups Cₙ with n ≤ 16"* — the `report()` function also emits `n₅`, `n₇`, `n₁₁`, `n₁₃`
via its `extra` list, so the printed table has columns the heading never mentions.
*Fix:* "…print `n_p` for every prime dividing `n`, with `n₂` and `n₃` first."

## L08 — Rings, Ideals, and Quotient Rings

No defects. The "every ideal of ℤ is `nℤ`" proof is clean, `⟨12,18⟩ = 6ℤ` ✓,
the SymPy `gcd` results and the CRT residue `8` all reproduce,
and the CRT figure (`8 ↦ (2,3)`, with the `ℤ/8ℤ ≇ ℤ/2ℤ × ℤ/4ℤ` warning) is correct.

**minor · unlabelled output**, as in L06: `print((23 % 3, 23 % 5))` emits a bare
`(2, 3)`.

## L09 — Integral Domains, Fields, and Finite Fields

**minor · the "common mistake" box gives a confused reason for a correct claim.**

> *"There is no field of order 4 isomorphic to ℤ/4ℤ, because `2 + 2 = 0` in ℤ/4ℤ
> while in a field of characteristic 2 one has `(1+1) = 0` but `1 ≠ 0`, and every
> nonzero element is a unit."*

The conclusion is right; the argument never lands, and the juxtaposition implies
ℤ/4ℤ has characteristic 2 — it has characteristic 4 (`1 + 1 = 2 ≠ 0`).
*Fix:* one sentence. *"ℤ/4ℤ is not a field because `2 · 2 = 0` with `2 ≠ 0`: it has a
zero-divisor, so it is not even an integral domain. The field of order 4 is
`F₂[x]/(x² + x + 1)`."*

Everything else is correct: `prime ⇒ irreducible` with the proof, `ℤ[√−5]` as the
standard non-UFD, the `F₈` construction, `(x+1)(x²+x) = 1`, and the full power table
`x³ = x+1 … x⁷ = 1`. The `Euclidean ⇒ PID ⇒ UFD` figure is right (including
"`ℤ[x]` is a UFD, not a PID"). Quiz: all five correct.

## L10 — A First Look at Galois + Capstone

**major · the Galois-correspondence figure draws one dashed line where it needs three,
and that line is wrong.** The caption promises
`ℚ(√2) ↔ ⟨τ⟩`, `ℚ(√3) ↔ ⟨σ⟩`, `ℚ(√6) ↔ ⟨στ⟩`. The drawing has a single horizontal
dashed line that runs from `ℚ(√2)` **straight through** the `ℚ(√3)` and `ℚ(√6)` boxes
— striking out both labels — and lands on `⟨τ⟩`. Rendered, it reads
"ℚ(√2) ↔ ℚ(√3) ↔ ℚ(√6) ↔ ⟨τ⟩", which is not a correspondence at all.
*Fix:* drop the middle dashed line entirely (the top `K ↔ {id}` and bottom
`ℚ ↔ Gal` ones carry the idea), or route three separate arcs below the middle row.

**minor · `Z2 × Z2`** in the figure where the course writes `C₂` everywhere else.

Worked example (the four-group table: `C₁₅`, `D₄`, `S₃`, `A₄` with their `n_p` and
Lagrange checks) is correct in every entry and the script reproduces it exactly.
Quiz: all five correct.

## C5 final exam

25 questions, keys `CADBADCBDACBDACDBCADBDCAB`, counts `A6 B6 C6 D7`.
**Every stem, key and explanation is correct.** Q6's A₄ argument (index 2 ⇒ normal ⇒
contains all three double transpositions ⇒ a Klein four-group inside a group of order
6) is valid, as is Q24's splitting-field degree count and Q16's `p | (q−1)` criterion.
Q25 ties the exam back to the project. No issues found.

## C5 course page and project

**major · the project as specified on the course page is not achievable in SymPy.**
The page promises a tool that *"verifies Lagrange and the Sylow counting theorems on
**every group of order at most 32** (the ones SymPy's combinatorics library already
knows)"*, with milestones *"Wk 8: conjugacy classes + Sylow counts for all |G| ≤ 16"*
and *"Wk 10: full |G| ≤ 32 table"*. SymPy has **no small-groups database** — it ships
`SymmetricGroup`, `AlternatingGroup`, `CyclicGroup`, `DihedralGroup`, `AbelianGroup`
and `PermutationGroup(generators)`, nothing more. There are 51 groups of order 32
alone; enumerating them needs GAP or Sage, which the course correctly refuses to
require. Grok's L10 code quietly narrows the scope to four named groups
(`C₁₅, D₄, S₃, A₄`) — the honest thing to run, but it leaves the course page
promising ten times the work.

Note this blurb is on the **course index page, which was scaffolded before the
lectures** — it may well be my text rather than Grok's. Either way it is the one
place where the delivered course and the published syllabus disagree materially.

*Fix (page side):* "…on every **named** group the library can build — the cyclic,
dihedral, symmetric, alternating and abelian families up to order 32." Milestones:
"Wk 8: all named groups of order ≤ 16; Wk 10: extend to order 32 and classify one
order by hand." *Fix (L10 side, optional):* loop the named families programmatically
rather than hard-coding four, so the printed table actually has ~20 rows.
L07's `.ext` carries the same claim and needs the same word ("named") added.

**minor · prereq.** `Prereq: Math C3 Proofs · C2 Linear Algebra helpful` — good, and
the form C4 should copy.

**minor · `course.md`** lacks the "Numbers to re-verify in a smoke-test" section
(same as C4).

---

# Cross-cutting

**major (both courses) · institution and course-number leaks.** `MA 441`, `18.100`,
`18.901` (×4) and `MIT's Introduction to Topology`, all in C4 (L07, L09 ×2, L10 ×2,
plus `course.md`). CLAUDE.md forbids named institutions in content; these read like
leftovers from the syllabus sources. Books (`Rudin`, `Abbott`, with accurate theorem
numbers) are fine and should stay.

**minor · the lectures never reference C1–C3.** The prereq appears only on the course
index; no lecture says "as in C3 Proofs" or links to one. Natural hooks that are
currently missing: C4 L01 → C3 (induction, sup/inf, proof by contradiction);
C4 L10 → C1 (ℝⁿ, open sets in the plane); C5 L09/L10 → C2 (a field extension as a
vector space, `[K : F]` as a dimension — C5 L10 uses degree arithmetic without ever
saying it is linear algebra). Cheap to add, and it is what makes the eight courses
read as one track. (The `.ext` blocks *do* forward-reference C6 and C7 well.)

**minor · ASCII/TeX notation leaks into figure text** while the prose uses Unicode
throughout: `y = x^2` (C4 L07), `R^n` (C4 L10), `S_n`/`A_n` (C5 L04), `r^2`, `r^-1`
(C5 L05), `F_{p^n}` (C5 L09 — literal TeX braces), `<1>` for `⟨1⟩` (C5 L02),
`Z2 × Z2` (C5 L10). The figures that *do* use Unicode (`ℚ(√2, √3)`, `π²/6`, `⟨τ⟩`)
prove it renders fine in SVG.

**minor · answer-key generator artefacts.** The keys are well balanced by letter
(`A6 B6 C6 D7` in both exams; ≥3 distinct letters in every quiz, no 4-of-a-kind) and
are **not** on an `ABCD` cycle — the explicit requirements are all met. But two
statistical fingerprints remain:

- **Zero adjacent repeats** in all 100 quiz answers and both 25-question exams.
  At random you would expect ~6 repeats per exam. A student who notices never has to
  consider the previous question's letter — that silently removes one option from
  every question in the course.
- **Q1 and Q5 share a letter in 15 of the 20 lecture quizzes** (e.g. C4 L01 `ACBDA`,
  L03 `BADCB`, L05 `ADCBA`, L06 `BDACB`, L08 `ACBDA`).

*Fix:* permute options within a handful of questions per course to introduce a few
adjacent repeats and break the Q1=Q5 pattern. (Low priority — nobody is cheating on a
self-graded quiz — but it is the kind of thing the external QC pass flags.)

**minor · `.ext` heading inconsistency inside C5.** L01–L05 head the block
`🔗 Where this is heading`; L06–L10 drop the emoji. C4 has none anywhere.

**nit · `plt.show()` in 5 of 10 C4 snippets** (L02, L04, L05, L08, L10). Correct for a
laptop user, but it blocks when the file is run headless, which is how a student
piping output to a terminal will first meet it. A one-line comment
(`# opens a window; use matplotlib.use("Agg") + savefig if you are headless`) would
save a confused minute. Not a defect.

**nit · landing-card markup.** `academy/math/index.html` gives C1–C3
`<span class="status live">Live</span>` but C4–C8 `<span class="status">Live</span>`.
`.status.live` is not defined in that page's CSS so they render identically, but the
coordination comment at the top of the file prescribes the `live` class. (C8 is mine
and has the same omission.)

**tooling observation · `qc-course.py` missed the only real text overflow.**
C4 L03's legend runs ~4–25 px past the viewBox and the check passed. Worth widening
the per-character width estimate for `text-anchor="start"` at `font-size ≤ 12`, since
the figure-rasterisation pass is the only thing that caught it.

---

# What is solidly right

Worth recording, because it is most of the work:

- **All 50 exam questions** across both finals are correct — stems, keys, distractors
  and explanations. That is the single highest-risk surface and it is clean.
- **99 of 100 quiz questions** are correct and the explanations say *why each
  distractor fails*, which is better than the bar.
- **All 20 code snippets run** and their printed numbers match the lecture text
  exactly — including the two that needed real care (the Sylow normalizer count and
  the `F₈` power table).
- **All but two worked examples recompute exactly**, several of them impressively
  (the Darboux `Uₙ − Lₙ = 1/n` derivation, the order-21 element count, the Weierstrass
  tail bound).
- **The SymPy convention traps are handled better than I handled them in C1–C3**:
  0-indexing and left-to-right multiplication are both called out in L01 and repeated
  where they bite.
- **The six discussion widgets** are correct throughout and genuinely good — the cube
  acting on its four space diagonals (`G ≅ S₄`, with orbit-stabilizer `8 × 3 = 24`),
  and the AES/`F₂₅₆` uniqueness answer, are both better than the prompt required.
- Format conformance is 100%: 5 objectives, 4 `section.lec`, analogy + warn box,
  one SVG with `role="img"` and a real `aria-label`, worked example, runnable `.hands`
  block, `.ext`, 5-question quiz, 5-bullet recap, prev/next nav — in every one of the
  20 lectures. Discussion widgets on weeks 3/6/9 only, with the prescribed
  `data-disc` ids. Zero broken links.

---

# Top issues, in order

1. **C5 L04 §4.4 — `(1 2 3) = (1 2)(2 3)(1 2)(1 3)(1 2)` is false**, and being
   odd-length it contradicts the parity theorem printed in the next sentence.
   The one item I would fix before anything else. *(critical)*
2. **C5 L03 §3.1 — `aH` and `Ha` are swapped** in the course's first demonstration
   that they differ. *(major)*
3. **C5 L06 §6.3 — "a 5-cycle and its inverse need not be conjugate in A₅" is false.**
   Replace the witness with the genuine `(1 2 3 4 5)` / `(1 3 5 2 4)` split. *(major)*
4. **C4 L03 worked example — the Newton-iteration identity is off by a step**
   (`aₙ − aₙ₊₁` vs `aₙ₊₁ − √2`); three orders of magnitude at `n = 2`. *(major)*
5. **Five figures contradict their own captions or the convention they teach** —
   C4 L04 (harmonic drawn converging), C4 L07 (green legend on fuchsia rectangles,
   first lower rectangle not flat), C4 L10 (open/closed dashing inverted, "unbounded"
   strip drawn bounded), C5 L10 (one dashed line striking through two labels),
   C4 L03 (legend text clipped outside the viewBox). *(major)*
6. **`MA 441`, `18.100`, `18.901` ×4 and "MIT's Introduction to Topology"** are
   published in C4 against the no-named-institutions rule. *(major)*
7. **The C5 project page promises every group of order ≤ 32 "that SymPy knows"** —
   SymPy knows no such list, and L10 delivers four named groups. *(major)*
8. Then the minors: the L05 ε-δ illustration that cannot illustrate its own point,
   the garbled `1/(1−x)` parenthetical, the ℤ/4ℤ "common mistake" reasoning, the
   ordered-field equivalence that needs the word *Archimedean*, the stray `}`, and
   the figure notation leaks.
