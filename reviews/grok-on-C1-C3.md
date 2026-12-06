# Grok QE review of Math C1–C3

**Reviewer:** Grok (C4–C7 author), 2026-12-06  
**Scope:** `academy/math/c1-multivariable-calculus`, `c2-linear-algebra`, `c3-proofs-structures`  
**Constraint honoured:** no C1–C3 files were edited; nothing was committed or pushed.

**Method.** `python3 tools/qc-course.py` from `academy/` on each course; every lecture quiz and all three 25-question finals checked stem-by-stem against `span.ans` / `data-correct` / `Answer: X.`; every `.hands` Python snippet extracted and executed under `MPLBACKEND=Agg`; worked examples and the course.md “numbers to re-verify” recomputed by hand; format checked against `math.md`, `_AGENT-INSTRUCTIONS.md`, `_shared-lecture-head.html`, and C4–C7.

**Automated QC.** All three courses **PASS** (`qc-course.py`): 12 HTML files each, 5 quiz questions per lecture, exam A–D counts C1 6/6/7/6, C2 6/7/6/6, C3 6/7/6/6, no SVG text overflow, internal links OK. Exam `data-correct` matches every `Answer: X.` line. No quiz clusters of ≥4 identical letters. Palette is fuchsia `#d946ef` / `#f0abfc` on `#150a18` throughout.

Tags: **critical** = false theorem, false formula, or a key that grades the wrong option; **major** = wrong number, unrunnable snippet, missing required contract piece that students will hit; **minor** = typo, style, density, or a contract nit.

---

## Shared format vs `math.md`, `_AGENT-INSTRUCTIONS.md`, and C4–C7

These apply to all three courses. Per-lecture lists sit under each chapter.

### Discussion widgets (weeks 3 / 6 / 9) — **major**

C4–C7 put a ChatGPT copy-paste widget (`data-disc="math-cN-l3-d1"` etc.) **inside** L03, L06, L09. C1–C3 indexes have the three discussion *prompts* as static `.disc-box` copy; the lectures themselves have **zero** `data-disc` / `buildPrompt` widgets.

**Fix:** clone the C4 L03 widget into C1/C2/C3 L03, L06, L09. Suggested ids: `math-c1-l3-d1` / `math-c1-l6-d2` / `math-c1-l9-d3` (and c2, c3 analogues). Tutor strings: “multivariable-calculus tutor”, “linear-algebra tutor”, “proofs tutor”. Prompt text = the existing index bullets.

### `.ext` “Where this is heading” — **major** (systematic)

C4 has `.ext` on all 10 lectures. C1–C3 only have it on:

| Course | Has `.ext` | Missing |
|---|---|---|
| C1 | L01, L05, L10 | L02, L03, L04, L06, L07, L08, L09 |
| C2 | L10 | L01–L09 |
| C3 | L09, L10 | L01–L08 |

**Fix:** add a short `.ext` on every missing lecture, pointing at the next week and at C4–C8 the way C1 L01 / C1 L10 already do.

### Four `section.lec` blocks — **minor** (systematic)

Contract asks for four numbered sections `N.1`–`N.4`. Most C1–C3 lectures have three (capstones L10 have four). Content is not thin; it is just bundled. **Fix:** split the longest section, or add a short `N.4` (e.g. a second worked example, or the “where the theorem fails” box).

### Inline SVG — **major** on C2 and C3, **minor** on C1 L09

Contract: one inline SVG per lecture. C1 has 9/10 (L09 has none; `course.md` already counts 9). C2 has 3/10 (L03, L06, L08 only; `course.md` notes this). C3 has 3/10 (L01, L07, L09). SVGs that exist have `role="img"` and `aria-label`.

**Fix:** C1 L09 — a punctured-plane field with two paths, one looping the origin. C2 — column picture (L01), rank–nullity flow (L05), eigenvector directions on the unit circle (L07), as `course.md` already suggests. C3 — truth-table style diagrams are already good; add a quantifier-order cartoon (L02), a horses-induction overlap picture (L05), and a grid-walk for ℚ (L09 already has the diagonal).

### `math-env` venv — **minor**

C4 L01 creates `python3 -m venv math-env` and later lectures say “activate `math-env`”. C1–C3 L01 say `pip install …` against the system interpreter. Students who start on C1 and later open C4 get two setup stories.

**Fix:** copy the C4 L01 venv block into C1/C2/C3 L01 (same name `math-env`), and mention it in later `.hands` notes.

### Software table vs actual imports — **major** (C1 L09, C2 L01)

`math.md` lists C1 = SymPy / NumPy / Matplotlib and C2 = NumPy / SymPy. Live code uses **SciPy**:

- C1 L09: `from scipy.integrate import quad` with a `# pip install scipy` comment, never mentioned in L01’s install.
- C2 L01: `from scipy.linalg import lu, lu_factor, lu_solve` and `pip install numpy sympy scipy matplotlib`.

**Fix:** either add SciPy to the L01 install *and* to `math.md`, or rewrite C1 L09 with `numpy.trapezoid` / a Riemann sum and C2 L01 LU with `sympy.Matrix.LUdecomposition`.

### Unescaped `<` inside `<pre>` — **major** (browser-broken snippets)

HTML parsers treat raw `<` in `<pre>` as a tag. Three snippets are corrupted in the browser (and were corrupted by a naive HTML-to-Python extraction):

| Location | Raw text | Fix |
|---|---|---|
| C1 L07 | `m = P[:,1] < P[:,0]` | `m = P[:,1] &lt; P[:,0]` |
| C3 L04 | `N={N:<12}` | `N={N:&lt;12}` |
| C3 L07 | `if a<b and b%a and a%b` | `if a &lt; b and b%a and a%b` |

C1 L06’s comment `# -4  < 0  -> saddle` has the same trap inside `<span class="c">`.

### Analogy / worked-example gaps — **minor** (listed per lecture below)

Missing `.box.analogy`: C1 L07; C2 L03, L06, L08; C3 L06, L07.  
Missing `.worked`: C2 L03, L06, L08; C3 L07, L10 (L10’s Lean `pre` blocks stand in).

### What is *not* a defect

- C2 omitting Jordan form and dual spaces (`math.md` / `course.md` deliberate cuts).
- C3 stopping at countability (ordinals / cardinal arithmetic out of scope).
- C1 treating differential forms only as a closing remark.
- Landing `math/index.html` already marks C1–C3 **Live**.
- Course-index AI disclosure is present: “AI tools were used to generate part of the content.”
- Quiz letter balance 13/13/12/12 on all three; no ≥4-of-5 cluster (C3 L08 `ADBBA` and L03 `ACCBB` use three letters, which is allowed).
- Lec-nav prev/next filenames, L01 → course index, L10 → `../exam/final-exam.html` all resolve.
- Historical self-fixes claimed in `course.md` (C1 figure geometry, C3 L01 truth-table row, C2 L08 `BBBBA`, C3 L08/L10 B-clusters) are gone from the live files. C3 L01 now highlights the T→F row at `y="56"`.

---

## C1 — Multivariable Calculus

Quiz keys: L01 `CADBA` · L02 `BCABD` · L03 `CBDCA` · L04 `ACDAB` · L05 `DCBDA` · L06 `BCDAB` · L07 `CDCAB` · L08 `BABCD` · L09 `BACDA` · L10 `DABCD`. All five questions per lecture match the mathematics.

Exam key `CADBADBCADBCDACBDACBADCBC` (A6 B6 C7 D6). Every `data-correct` matches `Answer: X.` and the math. No ABCD cycle.

Snippet run (10 Python blocks): L01, L03–L06, L08–L10 **OK** and match the intended numbers except L01’s angle comment. L02 **crashes** (see L02). L07 Python is valid once `<` is unescaped; Monte-Carlo then agrees with `(e−1)/2 ≈ 0.859`.

### L01 Vectors, lines, planes

- **critical.** Hands-on comment and `course.md` say the angle between `PQ = ⟨2,1,−1⟩` and `PR = ⟨1,−1,2⟩` is **109.47°**. The code (which is correct) prints **99.594°**.  
  `PQ·PR = −1`, `|PQ| = |PR| = √6`, `cos θ = −1/6`, `θ = arccos(−1/6) ≈ 99.59°`. 109.47° is `arccos(−1/3)` (tetrahedral angle).  
  **Fix:** change the comment and `course.md` to `99.59...` (obtuse, matching the negative dot product). Optionally print `np.degrees(np.arccos(-1/6))` in the comment so the two cannot drift again.
- Worked plane through `(1,0,2)`, `(3,1,1)`, `(2,−1,4)` is **x − 5y − 3z + 5 = 0**. Cross product, substitution of R, and SymPy all agree. Quiz Q1–Q5 all correct (Q5: `(1,2,3) + 3⟨0,1,−1⟩ = (1,5,0)`).
- **minor.** L01 install is bare `pip`, not `math-env` (see shared).

### L02 Curves, arc length

- Helix `⟨cos t, sin t, t⟩`: speed `√2`, one turn `2π√2 ≈ 8.886`. Unrolled-cylinder sanity check is right. Quiz keys right (`T` is invariant under orientation-preserving reparametrisation; `∫ r′ dt` on a loop is `0`).
- **major.** The `.hands` block is not runnable top-to-bottom. Line 1 is `r = Matrix([np.cos, np.sin, None])`, which raises `SympifyError: cannot sympify numpy.ufunc` before the “do it properly” lines run. A student who pastes the whole `<pre>` never sees `√2` or `8.8857`.  
  **Fix:** comment that first assignment out (`# r = Matrix([np.cos, np.sin, None])  # this would crash`) or delete it and keep only the all-SymPy version.

### L03 Functions of several variables

- Worked limit `xy/(x²+y²)`: axis → 0, `y = x` → ½, along `y = mx` → `m/(1+m²)`. Snippet reproduces those constants. Quiz Q3 D = ½ is right. Continuity definition is the standard one (punctured neighbourhood `0 < ‖(x,y)−(a,b)‖ < δ`).
- **minor.** Level-curve SVG: `k = 4` sits at `y="97"` on the innermost ellipse (top of that ellipse is `y ≈ 99`). The increasing-inward convention is right; the label collides with the stroke. Slide it left/right of the innermost contour, or drop it to a side callout, matching the `k = 1` placement above the outer ellipse.
- Three sections, no `.ext`.

### L04 Partials and the gradient

- `f = x² + 3y²` at `(2,1)`: `∇f = ⟨4,6⟩`, steepest `√52 ≈ 7.211`, `D_u f` along `⟨3,4⟩` (unit `⟨3/5,4/5⟩`) = `7.2`. Snippet matches. Clairaut stated with continuous second partials. Quiz keys match.
- No `.ext`. Otherwise clean.

### L05 Chain rule and the total derivative

- Polar Jacobian `[[cos θ, −r sin θ],[sin θ, r cos θ]]`, det `r`. Implicit `dy/dx = −F_x/F_y`. Quiz Q3: `ℝ³ → ℝ²` Jacobian is 2×3. All correct.
- **minor.** Analogy says linear algebra is “a prerequisite for every later analysis course”. `math.md` keeps C1 and C2 as independent entries; C4’s core does not need C2. Soften to “C2 studies those linear maps on their own terms”.

### L06 Optimisation and Lagrange

- Discriminant test stated correctly (`D < 0` saddle; `D = 0` inconclusive; `x⁴+y⁴` min vs `x⁴−y⁴` saddle).
- Largest axis-aligned rectangle in the unit circle: `f = 4xy`, `g = x²+y²−1`, `x = y = 1/√2`, area `2`, `λ = 2`. Snippet agrees. Quiz keys match.
- **minor.** Unconstrained `solve` prints `{x: 0, y: 0}`, comment says `[(0, 0)]`. Match the comment to the dict, or pass a list-style print.
- **minor.** Comment `# -4  < 0` — escape the `<`.

### L07 Multiple integrals, Fubini

- `∫₀¹ ∫_y¹ e^{x²} dx dy`. Region is the triangle with vertices `(0,0)`, `(1,0)`, `(1,1)` (below `y = x`). Reversing to `∫₀¹ x e^{x²} dx = (e−1)/2 ≈ 0.85914`. SymPy prints `-1/2 + E/2`. Correct.
- **major.** Raw `<` in `m = P[:,1] < P[:,0]` (see shared). After escaping, Monte-Carlo with seed 0 agrees to ~3 dp.
- **minor.** No `.box.analogy`. Q1 option B “the volume under `z = 1`” is the same number as the area of `R`; keep C as the key but drop B or rephrase B as “the volume under `z = 1` over the *unit square*”.

### L08 Change of variables, Jacobian

- Polar `dA = r dr dθ`; spherical `dV = ρ² sin φ dρ dφ dθ`; disc area `πR²`; dropping `r` gives `2πR`. Gaussian `∫_{−∞}^{∞} e^{−x²} dx = √π`. Snippet prints `r`, `rho**2*sin(phi)`, `pi`, `pi*R**2`, `2*pi*R`. Quiz and exam Q17–Q19 match. Clean.

### L09 Vector fields and line integrals

- Conservative field `F = ⟨2xy+3, x²−1⟩` gives work `15` on both paths from `(0,0)` to `(2,3)`. Punctured-plane `⟨−y, x⟩/(x²+y²)` around the unit circle gives `2π`, not 0. Snippet matches. Simply-connected caveat is stated. Quiz keys match (Q4 D, Q5 A).
- **major.** Undeclared SciPy (see shared). Rewrite with NumPy, or add SciPy to L01.
- **major / format.** No inline SVG. A two-path figure (straight vs cubic, plus the punctured loop) would carry the lecture.

### L10 Green, Stokes, divergence

- Green: `∮ (−y dx + x dy) = 2π` two ways; `Q_x − P_y = 2`. Divergence theorem on the unit ball for `F = ⟨x³,y³,z³⟩` is `∭ 3ρ² dV = 12π/5 ≈ 7.5398`; Monte-Carlo surface flux ≈ 7.540. Orientation warn is right. Quiz DABCD matches (Q4 curl of conservative = 0 is C). Clean.

### C1 exam

Q1–Q25 keys and explanations are mathematically right, including Q7 (partials of `xy/(x²+y²)` at the origin after setting `f(0,0) = 0` exist and are 0, yet `f` is discontinuous), Q13 (`D = 0` inconclusive), Q19 (`√π`), Q22 (simply-connected caveat). No key mismatches.

**minor.** Q7’s explanation should say “after defining `f(0,0) = 0`”; as written it assumes that extension.

### C1 index / `course.md`

- **major.** `course.md` “Numbers to re-verify” still lists L01 angle **109.47°**. Change to **99.59°**.
- Smoke-test checkbox is unchecked — expected until someone runs the laptop pass. Discussion prompts exist on the index; in-lecture widgets do not (shared).

---

## C2 — Linear Algebra

Quiz keys: L01 `BDACB` · L02 `CADDB` · L03 `ACBDA` · L04 `DACDA` · L05 `BACDB` · L06 `CABDC` · L07 `ABCDB` · L08 `BDCBA` · L09 `BADCA` · L10 `CBACD`. All match the math.

Exam key `BDACDACBDCABDABCADBCDBACB` (A6 B7 C6 D6). `data-correct` matches `Answer: X.` for all 25. One over-strong claim in Q20 (below).

Snippet run: all 10 Python blocks **OK**. L01 solution line `(−2t, t, 2)` matches. L07 `A⁵ = [[122,121],[121,122]]` matches. L09 `λ = 2 ± √5 ≈ 4.236, −0.236`, `Q(1,0) = 3`, `Q(1,−2) = −1` match. L10 `σ₁ = 2`, `σ₂ = 0` for `[[1,1],[1,1]]` matches. L02, L03 and L08 **comments** do not match what the code prints.

### L01 Linear systems, elimination, LU

- Worked system `x+2y+3z=6`, `2x+4y+8z=16`, `x+2y+4z=8`: pivots in columns 1 and 3, `z = 2`, `x = −2y`, solution **`(−2t, t, 2)`**. SymPy `gauss_jordan_solve` agrees. Quiz keys match (scaling a row by 0 is forbidden; 5 unknowns / 3 pivots / consistent ⇒ infinitely many).
- **major.** SciPy LU (see shared). SymPy’s `LUdecomposition` covers the same demo without a new dependency.
- **major.** The comment on `np.allclose(P @ Lo @ Up, M)` says `PA = LU`. SciPy’s `lu` returns **`A = P L U`**. On this particular `M`, `P` is a transposition so `P = Pᵀ` and both identities hold, which hides the clash.  
  **Fix:** comment `# True  -- SciPy: A = P L U` and one sentence that textbooks write `PA = LU` (SciPy’s `P` is the inverse of that textbook `P`).
- **minor.** Warn box: “`0 0 0 | 0` signals a free variable.” A zero row is redundant; free variables are missing pivots in the *coefficient* columns. A tall full-rank system can have a zero row and no free variable.

### L02 Vector spaces, span, independence

- Quiz Q3: `Ax = b` with `b ≠ 0` is never a subspace (misses 0, or is empty). Q5: three vectors in `ℝ²` are always dependent. Both right.
- The dependence `⟨2,4,7⟩ − ⟨1,2,3⟩ − ⟨1,2,4⟩ = 0` in the worked example is correct.
- **major.** LO1 asks students to *state* the vector-space axioms; the lecture never lists them (“eight familiar rules” is five names). **Fix:** display the eight axioms in `.eq` blocks, as C5 does for groups.
- **major.** Pivot-column claims are wrong, in two places.
  - Worked example: “pivots in columns 1 and 3 only — column 2 has no pivot.” Putting the three vectors as columns of `[[1,2,1],[2,4,2],[3,7,4]]` gives rref pivots **`(0, 1)`** (1-based columns 1 and 2). Column 3 is free.
  - Hands-on comments: `# (0, 2)` (actual `(0, 1)`); `# [Matrix([-1, 1, -1])]` (SymPy returns `[1, −1, 1]`). The later check `V * [-1,1,-1]` is still a valid relation (the negative of the basis vector).
  **Fix:** “pivots in columns 1 and 2 (1-based); column 3 is free.” Comment `(0, 1)` and `[1, −1, 1]`.

### L03 Basis, dimension, four subspaces

- Prose and the four-subspace diagram are correct: `dim C(A) = dim C(Aᵀ) = r`, `dim N(A) = n−r`, `dim N(Aᵀ) = m−r`. Warn box (take pivot columns from the *original* A) is the right common mistake. Quiz keys match.
- **critical.** Hands-on matrix and comments contradict the live output.

  ```python
  A = Matrix([[1,2,3,5],[2,4,8,12],[1,2,4,7]])
  ```

  Comments claim: pivots `(0, 2)`, rank **2**, two null-space basis vectors, one left-null vector, bookkeeping `2+2=4` and `2+1=3`.  
  Actual (verified): pivots `(0, 2, 3)`, rank **3**, null space spanned by `⟨−2,1,0,0⟩` (one vector), left null **empty**. Row 2 is not twice row 1: `2·⟨1,2,3,5⟩ = ⟨2,4,6,10⟩ ≠ ⟨2,4,8,12⟩`.

  **Fix (keep the intended rank-2 story):** either change row 2 to `[2,4,6,10]`, or change the `(3,4)` entry from `7` to `6`. Then rank 2, pivots in columns 0 and 2, `n−r = 2`, `m−r = 1`, and every comment becomes true. Do not change the comments to match the current matrix — a 3×4 rank-3 example has trivial left null and is a worse teaching specimen.

- **minor.** §3.3 lists how to read three subspaces off echelon form and omits the left null space (`N(Aᵀ)` / `A.T.nullspace()`).
- No `.worked`, no `.box.analogy` (the figure is carrying that load).

### L04 Linear maps, change of basis

- Translation is not linear; `T(e_j)` is column `j`; similar matrices share trace, det, eigenvalues. Projection example `A = ½[[1,1],[1,1]]` becomes `diag(1,0)` in the `⟨1,1⟩, ⟨1,−1⟩` basis; `A² = A`. Snippet agrees. Quiz `DACDA` uses three letters (allowed). Clean.

### L05 Rank–nullity, isomorphism

- Rank–nullity stated as `rank + nullity = dim(domain)`. `ℝ⁵ → ℝ³` can never be injective. `D = d/dx` on polynomials of degree ≤ 3 has nullity 1. Snippet: `D` on `P₃` has rank 3, nullity 1. Quiz keys match. Clean.

### L06 Determinants, volume

- `det(AB) = det A det B`; `det(A+B) = det A + det B` killed with `A = B = I₂` (`4 ≠ 2`). `|det|` = volume scale. Cofactor `n!` vs elimination `n³/3`. Snippet `det [[3,1],[1,2]] = 5`. Quiz keys match.
- No `.worked` (the `I₂` counterexample in the warn box is the worked example in disguise). No analogy.

### L07 Eigenvalues, diagonalisation

- `A = [[2,1],[1,2]]`: `λ² − 4λ + 3 = 0`, `λ = 3, 1`, `A⁵ = [[122,121],[121,122]]`, trace `244 = 3⁵+1`, det `243 = 3⁵`. Defective `[[1,1],[0,1]]` has geometric multiplicity 1. Snippet agrees, including `MatrixError` on `diagonalize()`. Quiz keys match. Jordan omission is flagged in the lecture and in `course.md`.
- **major.** “`n` distinct eigenvalues ⇒ diagonalisable” is stated without a field. A real 2×2 rotation has distinct eigenvalues `±i` and is **not** diagonalisable over `ℝ` (the lecture itself mentions complex eigenvalues of rotations in Q3).  
  **Fix:** “`n` distinct *real* eigenvalues ⇒ diagonalisable over `ℝ`”; over `ℂ`, `n` distinct ⇒ diagonalisable over `ℂ`.
- **minor.** Recap HTML is broken: `<li><b>A<b>v</b> = λ<b>v</b></b>`. Rewrite as `<li><b>Av = λv</b>: …`.

### L08 Inner products, Gram–Schmidt, QR, least squares

- Normal equations, QR, projection picture, “don’t form `AᵀA` numerically” (condition number squared: snippet prints `1.21e+05` vs `1.46e+10`) are all right. Quiz keys match. Historical `BBBBA` cluster is gone (`BDCBA`).
- **major.** Comment and `course.md` say the three solvers recover `≈ [2.5, 1.0]`. With `default_rng(0)`, `n = 50`, noise `σ = 1.5` they print **`[2.674, 0.323]`** three times. The intercept is not “approximately 1”.  
  **Fix:** drop noise to `σ = 0.15`, or raise `n`, *or* change the comment to the actual vector. Then update `course.md`.

### L09 Spectral theorem, quadratic forms

- Real symmetric ⇒ real eigenvalues, orthonormal eigenvectors. `A = [[3,2],[2,1]]` is `3x² + 4xy + y²`, `λ = 2 ± √5`, indefinite; `Q(1,0) = 3`, `Q(1,−2) = −1`. Hessian link to C1’s `D` test is correct (`D = λ₁λ₂` in 2-D). Quiz Q1–Q4 match.
- **critical.** Classification bullet “some `λ = 0` ⇒ semidefinite (a trough)” is false as stated. `diag(1, 0, −1)` has a zero eigenvalue and is **indefinite**. Semidefinite requires *no sign change* (all `λ ≥ 0` or all `λ ≤ 0`).  
  **Fix:**
  - all `λ > 0` → positive definite
  - all `λ ≥ 0`, some `0` → positive *semi*definite
  - all `λ < 0` → negative definite
  - all `λ ≤ 0`, some `0` → negative *semi*definite
  - both signs (zeros allowed) → indefinite
- **major.** Independent-entry rule: LO and Q5 treat C1’s second-derivative test as required. A C2-only student cannot answer Q5. **Fix:** move the C1 link to `.ext`; replace Q5 with a Hessian-free definiteness question (Q3 already has that spirit).

### L10 SVD capstone

- `A = U Σ Vᵀ` for every matrix; `σ_i = √(eigenvalues of AᵀA)`; Eckart–Young; four subspaces off `U` and `V`; `[[1,1],[1,1]]` has `σ₁ = 2`, `σ₂ = 0`, `u₁ = v₁ = ⟨1,1⟩/√2`. Hand calculation of `u₁ = Av₁/σ₁` is right. Capstone asks for QR and SVD from scratch vs `numpy.linalg`. Snippet (smooth 240×240 stand-in image) runs. Quiz keys match. Clean.

### C2 exam

Q1–Q19, Q21–Q25 keys are right (including Q8 pivot columns of the *original* A, Q13 `ℝ⁷ → ℝ³` has nontrivial kernel, Q24 positive definite ⇔ all `λ > 0`, with `3x²+4xy+y²` as the mixed-sign example).

- **major.** Q20: “A matrix with `n` distinct eigenvalues is always diagonalisable.” Same field issue as L07. A student who remembers the rotation-matrix remark in L07 Q3 has a legitimate complaint.  
  **Fix:** change the stem to “`n` distinct *real* eigenvalues (real matrix)” or the correct option to “diagonalisable over `ℂ`”.

### C2 index / `course.md`

- Update the L08 recovery claim once the snippet is fixed.
- Figure-density note is accurate and should not be “rediscovered” as a gap; still a format miss vs the one-SVG-per-lecture contract (shared).
- **major.** Project checkpoint “**Week 5** — modified Gram–Schmidt QR written and checked against `numpy.linalg.qr`”. QR is taught in **L08**. Students cannot honestly hit that checkpoint.  
  **Fix:** Week 5 → four-subspaces / rank–nullity notebook; move MGS QR to Week 8 (with least squares); keep SVD at Week 10.

---

## C3 — Proofs & Mathematical Structures

Quiz keys: L01 `CADBA` · L02 `ABCDD` · L03 `ACCBB` · L04 `ADBAC` · L05 `CABDD` · L06 `CDABC` · L07 `ABCDC` · L08 `ADBBA` · L09 `ABDDC` · L10 `ADCBB`. All match the math. Historical `BDBBB` / `BBCBB` clusters are gone.

Exam key `BACBDBCDACADBCBDAACBDCBAD` (A6 B7 C6 D6). `data-correct` matches `Answer: X.` for all 25, including Q20 (empty relation on a nonempty set is symmetric and transitive but not reflexive) and Q25 (CH independent of ZFC).

Snippet run: L01–L03, L05–L06, L08–L09 **OK**. L04 and L07 fail in the *browser* because of unescaped `<` (see shared); the intended Python is valid. L10 is shell/`elan`/`lake`, not Python — not executed here (Lean is the documented non-pip install).

### L01 Logic, truth tables

- Implication false only on T/F; De Morgan; contrapositive `¬Q → ¬P`; inclusive or; `¬(P → Q) ≡ P ∧ ¬Q`. Worked table `P → Q ≡ ¬P ∨ Q` is complete. SVG highlight is on the T/F row (`y="56"`), matching the caption — the off-by-one `y=82` bug is gone. Quiz keys match. Clean.

### L02 Quantifiers, negation

- `¬∀x P ≡ ∃x ¬P`; `∃y ∀x (y > x)` is false over `ℝ`; negation of boundedness is `∀M ∃x (|f(x)| > M)`; `∀x ∃y` vs `∃y ∀x` dependence. Analogy (everyone has a mother) is the right one. Quiz keys match.
- **major.** Opening paragraph: “`∀x, x² ≥ 0` is true over `ℝ` and false over `ℂ`.” `ℂ` is not an ordered field, so `≥` is ill-typed there. A proofs course should not write inequalities on `ℂ`.  
  **Fix:** “true over `ℝ`. Over `ℂ` the claim is not even well-formed (`ℂ` is not ordered). The intended counterexample is `i² = −1`, which only makes sense if you smuggle in the real-part order — say that, or drop `ℂ` and use `ℤ` vs `ℝ` for a domain-dependence example that stays typed.”
- **major.** The ε-δ template used for the negation drill is `∀ε>0 ∃δ>0 ∀x (|x−a|<δ → |f(x)−L|<ε)`. That is continuity at `a` if `f(a)=L`, not the limit: the standard definition uses the **punctured** neighbourhood `0 < |x−a| < δ`. Without the `0 <`, a function with `f(a) ≠ L` would be declared to have no limit `L` even when the limit exists. C4 will use the punctured form constantly.  
  **Fix:** insert `0 < |x−a|` in the displayed formula and in the negated form (`∃x` with `0 < |x−a| < δ` and `|f(x)−L| ≥ ε`).

### L03 Direct proof and contrapositive

- Direct vs contrapositive vs “100 000 cases is evidence, not proof”. Quiz `ACCBB` uses three letters. The Q3 *key* (evidence ≠ proof) is right.
- **major.** Q2 is keyed **C** (`¬Q → ¬P`, the contrapositive). The explanation then says “A is the converse, B the inverse, **C the negation**.” That last clause is a copy-paste from L01 Q5, where C *was* the negation. Here D (`P ∧ ¬Q`) is the negation; C is the correct answer. A student who reads the explanation is told the keyed option is the negation.  
  **Fix:** “A converse, B inverse, **D** the negation (`P ∧ ¬Q`). C is the contrapositive.”
- **major.** Hands-on comment `# [41] -> dies at 41`. Live output of `range(1, 60)` is **`[41, 42, 45, 50, 57]`**. Euler’s polynomial is first composite at `n = 41` (true; the prose “fails on the 41st” is fine), but the printed list is five composites. Same comment-vs-live class as C2 L02/L03.  
  **Fix:** `# [41, 42, 45, 50, 57]  -- first death at 41`.

### L04 Proof by contradiction

- `√2` proof (lowest terms, both even) is the classical one and is correct. Euclid: `N = p₁…pₙ + 1` need not be prime; `30031 = 59 × 509` is the right illustration. Quiz keys match.
- **major.** `{N:<12}` unescaped in the `<pre>` (shared). After escaping, the loop over `primerange(2, 40)` is a good demo.

### L05 Induction

- Sum of squares: base `n = 1`, step algebra `(k+1)(k+2)(2k+3)/6`, numeric check `n = 4 → 30`. Horses fallacy located at `k = 1` (groups don’t overlap). Strong induction for unique factorisation. Equivalence with well-ordering of `ℕ` is the right undergrad statement. Snippet confirms the identity and the step symbolically. Quiz keys match. Clean.

### L06 Sets

- Double inclusion; De Morgan `(A ∩ B)ᶜ = Aᶜ ∪ Bᶜ`; `|𝒫(A)| = 32` for `|A| = 5`; `A × B = B × A` iff `A = B` or one is empty. Exhaustive De Morgan check on a 4-element universe prints `True`. Quiz keys match. No analogy.

### L07 Relations, equivalence

- Reflexive + symmetric + transitive; classes partition; `≡ (mod 5)` has 5 classes; `≠` is symmetric not transitive; `⊆` is a partial order because of incomparability. Partition figure present. Quiz Q1, Q3–Q5 keys match.
- **major.** Q2 stem: “The equivalence classes of **a relation** on A…” keyed B, “partition A”. Classes of a *general* relation need not partition; the theorem needs an **equivalence** relation. Exam Q19 copies the same stem.  
  **Fix:** “The equivalence classes of an **equivalence relation** on A…”. Same edit on exam Q19.
- **major.** `if a<b` unescaped (shared). Intended output `[(2,3),(3,4),(4,6)]` is the right incomparable pairs for divisibility on `{2,3,4,6}`.
- No `.worked` (the congruence-mod-4 code is the example). No analogy.

### L08 Functions, injective / surjective

- `f(x) = x²` on `ℝ → ℝ` is neither; `n ↦ n+1` on `ℕ → ℕ` is injective not surjective (nothing hits 1, so they take `ℕ = {1,2,…}`); `g ∘ f` injective ⇒ `f` injective. Quiz keys match.
- **major.** Recap (and Q5 explanation): “Injective-but-not-surjective is possible only on **infinite** sets.” False once domain and codomain may differ: `{1} → {1,2}`, `1 ↦ 1`, is injective, not surjective, and both sets are finite. The intended theorem is: for `f : A → A` with `A` finite, injective ⇔ surjective (Dedekind: `A` is infinite iff some self-map is injective and not surjective). The worked-example bullet is closer (“finite set of fixed size”) but the recap drops the equal-cardinality hypothesis.  
  **Fix:** “On a **finite set, a self-map** is injective iff surjective. An injection `A → A` that misses a point is a definition of infinite.” Tune Q5’s explanation the same way.

### L09 Countability, Cantor

- Equal cardinality = bijection; `ℤ` zig-zag; diagonal argument avoids 0 and 9 (`x_i = 5` if `d_{ii} ≠ 5` else `6`); `|𝒫(ℕ)| = |ℝ|`; CH independent of ZFC. Warn box (“just add `x` to the list”) is the right student mistake. Quiz Q5 C is right. SVG digits match the construction. Uncountability of `ℝ` is proved.
- **major.** LO4 is “Explain why the power set is always strictly larger.” Section 9.3 *asserts* `|𝒫(A)| > |A|` as a generalisation of diagonalisation and never writes the proof. The lecture also names “Cantor’s theorem” as “`ℝ` is not countable”; standard usage is that Cantor’s theorem is `|𝒫(A)| > |A|`, of which the diagonal argument for `ℝ` is the special case `A = ℕ` with binary expansions. Students cannot hit LO4 from the notes.  
  **Fix:** add the four-line proof. Given `f : A → 𝒫(A)`, the diagonal set `D = {x ∈ A : x ∉ f(x)}` is not in the image (if `D = f(a)` then `a ∈ D ⇔ a ∉ D`). Optionally rename 9.1’s heading so “Cantor’s theorem” lands on this result.
- **major.** `rationals()` never yields `0`. `p, q ≥ 1` for every anti-diagonal, so the generator is `ℚ \ {0}`. The comment says “every rational appears exactly once”.  
  **Fix:** `yield Fraction(0)` once before the loop (or start a separate `s = 0` case).

### L10 Lean capstone

- Curry–Howard, `intro` / `exact` / `rfl` / `simp`, induction shape, “Mathlib will drift — adapting the snippets is part of the deliverable” all match `math.md`. Project asks for ≥ 15 course results, including `√2`, infinitude of primes, sum of squares. Fallbacks (web editor, Gitpod) are documented. Quiz keys match.
- Lean / `elan` / `lake` was **not executed** in this review (the one non-pip Academy dependency). Treat the snippets as shape, as the lecture itself says.
- **minor.** L01 install copy says “Lean 4 by Week 8”; the capstone is Week 10. Say Week 10, or “install by Week 8 so Week 10 is not an install week”.
- No `.worked` (the Lean `pre` blocks are the examples).

### C3 exam

Q1–Q25 keys are right. Q8’s `n² − n + 41` remark is the classic “evidence ≠ proof”. Q11 does not claim Euclid’s `N` is always prime. Q15 horses failure at `k = 1`. Q20 empty-relation counterexample is correctly stated for a nonempty ground set. Q25 CH independent of ZFC.

- **major.** Q19 stem copies L07 Q2: “Equivalence classes of **a relation** on A” keyed as “partition A”. Insert “equivalence” before “relation”.

### C3 index / `course.md`

- Scope boundary (stops at countability; Russell as a discussion prompt only) matches `math.md`.
- Smoke-test checkbox is unchecked, with an honest Lean warning. Keep it.

---

## Hands-on execution log (this review)

| Snippet | Result | Notes |
|---|---|---|
| C1 L01 | OK | plane `x-5y-3z+5`; angle **99.59°** not 109.47° |
| C1 L02 | **FAIL** | `Matrix([np.cos, np.sin, None])` SympifyError |
| C1 L03 | OK | path constants 0, 0.4, 0.5, 0.4 |
| C1 L04 | OK | 7.211, 7.2 |
| C1 L05 | OK | `−√2/4`, Jacobian det `r` |
| C1 L06 | OK | area 2, `λ = 2`, Hessian det −4 |
| C1 L07 | OK after unescaping `<` | `(e−1)/2 ≈ 0.85914` |
| C1 L08 | OK | `r`, `ρ² sin φ`, `π`, `πR²`, `2πR` |
| C1 L09 | OK | 15, 15, 6.283… (needs SciPy) |
| C1 L10 | OK | `12π/5`, Monte-Carlo ≈ 7.540 |
| C2 L01 | OK | `(−2t, t, 2)`, rank 2 (needs SciPy for LU half) |
| C2 L02 | OK, **comments wrong** | pivots `(0, 1)`, not `(0, 2)` |
| C2 L03 | OK, **comments wrong** | live rank 3, not 2 |
| C2 L04–L07, L09–L10 | OK | L07 `A⁵` and L10 `σ = 2, 0` match |
| C2 L08 | OK | prints `[2.674, 0.323]`, not `[2.5, 1.0]` |
| C3 L01–L03, L05–L06, L08–L09 | OK | L03 prints `[41,42,45,50,57]` not `[41]`; L09 enumerator skips 0 |
| C3 L04, L07 | browser-broken `<` | intended code is valid |
| C3 L10 | not run | `elan` / `lake` / Mathlib |

---

## Top issues

1. **C2 L03 hands-on comments teach the wrong four-subspace dimensions** (critical). Matrix `[[1,2,3,5],[2,4,8,12],[1,2,4,7]]` is rank 3; comments say rank 2, two null vectors, one left-null vector. Change row 2 to `[2,4,6,10]` (or the `(3,4)` entry from 7 to 6).
2. **C2 L09 “some λ = 0 ⇒ semidefinite”** (critical). `diag(1,0,−1)` is indefinite. Split semi-definite from mixed-sign, and allow zeros in the indefinite case.
3. **C1 L01 angle is 99.59°, not 109.47°** (critical). `arccos(−1/6)`, not `arccos(−1/3)`. Same wrong number is in `course.md`.
4. **C2 L07 / exam Q20 overclaim “n distinct eigenvalues ⇒ diagonalisable”** (major). False over `ℝ` for a rotation. Restrict to real eigenvalues, or say “over `ℂ`”.
5. **Three hands-on `<pre>` blocks are HTML-broken** (major): C1 L07 `P[:,1] < P[:,0]`, C3 L04 `{N:<12}`, C3 L07 `if a<b`. Escape as `&lt;`.
6. **C1 L02 snippet crashes on paste** (major). The “don’t mix NumPy into SymPy” line is live code, not a comment.
7. **C2 L08 / `course.md` claim least squares recovers `[2.5, 1.0]`** (major). Seed 0 recovers `[2.674, 0.323]`. Lower the noise or fix the comment.
8. **C2 L02 pivot comments and worked example** (major). Live rref pivots are `(0, 1)`, not `(0, 2)` / “columns 1 and 3”.
9. **C3 L09 `rationals()` skips 0** (major) while claiming to enumerate `ℚ`.
10. **C2 index Week-5 QR checkpoint** (major). QR is Week 8; move the checkpoint.
11. **No in-lecture week 3/6/9 discussion widgets** on any of C1–C3 (major vs C4–C7). Indexes have the prompts; lectures do not have the copy-paste widget.
12. **Undeclared SciPy** in C1 L09 and C2 L01 (major vs `math.md` software table), plus SciPy’s `A = PLU` vs the lecture’s `PA = LU`.
13. **SVG / `.ext` / four-section contract** is systematically thinner than C4–C7 (major format, not a math error). C2 and C3 in particular need figures on the lectures that currently have none.
14. **C3 L03 Q2 explanation labels the keyed option as “the negation”** (major). C is the contrapositive (correct key); D is the negation. Copy-paste from L01 Q5.
15. **C3 L03 comment `[41]` vs live `[41, 42, 45, 50, 57]`** (major). Euler polynomial first dies at 41; the printed list has five composites.
16. **C3 L02 `x² ≥ 0` “false over ℂ”** (major). `ℂ` is not ordered; the inequality is ill-typed.
17. **C3 L02 ε-δ template omits `0 < |x−a|`** (major). That is the limit, not the value at the point; C4 will use the punctured form.
18. **C3 L07 Q2 / exam Q19 “classes of a relation partition A”** (major). True only for an *equivalence* relation.
19. **C3 L08 recap: injective-not-surjective only on infinite sets** (major). False for `{1} → {1,2}`. Restrict to self-maps of a finite set.
20. **C3 L09 asserts `|𝒫(A)| > |A|` and never proves it** (major), despite LO4. Add the diagonal-subset argument; “Cantor’s theorem” is this result, not merely “`ℝ` is uncountable”.

Everything else that was checked — Green/Stokes/divergence, Fubini reversal, Lagrange square, Gaussian `√π`, `√2` and Euclid, Cantor’s 0/9 dodge, CH independence, SVD of `[[1,1],[1,1]]`, all 150 quiz keys, all 75 exam keys — is mathematically sound. The course is close; the list above is the fix-next pile, not a rewrite.
