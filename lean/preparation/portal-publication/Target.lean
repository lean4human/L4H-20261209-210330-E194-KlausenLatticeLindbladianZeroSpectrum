import Mathlib

open scoped ENNReal BigOperators

/-- Square-summable complex matrix kernels, identifying Hilbert–Schmidt operators on the line. -/
noncomputable abbrev KlausenLattice.KernelSpace := lp (fun _ : ℤ × ℤ => ℂ) 2

/-- Matrix support of the Hamiltonian and the localized jump operators. -/
def KlausenLattice.IsFiniteRange (r : ℕ) (h : ℤ → ℤ → ℂ) (ℓ : ℤ → ℤ → ℤ → ℂ) : Prop :=
  (∀ x y, (r : ℤ) < |x - y| → h x y = 0) ∧
  (∀ k x y, (r : ℤ) < max |x - k| |y - k| → ℓ k x y = 0)

/-- Simultaneous translation of all matrix indices by one lattice site. -/
def KlausenLattice.IsTranslationInvariant (h : ℤ → ℤ → ℂ) (ℓ : ℤ → ℤ → ℤ → ℂ) : Prop :=
  (∀ x y, h (x + 1) (y + 1) = h x y) ∧
  (∀ k x y, ℓ (k + 1) (x + 1) (y + 1) = ℓ k x y)

/-- The Lindblad generator in matrix elements; all index sums are unconditional sums. -/
noncomputable def KlausenLattice.lindbladEntry (g : ℝ) (h : ℤ → ℤ → ℂ) (ℓ : ℤ → ℤ → ℤ → ℂ)
    (ρ : ℤ × ℤ → ℂ) (x y : ℤ) : ℂ :=
  -Complex.I * ((∑' z, h x z * ρ (z, y)) - ∑' z, ρ (x, z) * h z y) +
    (g : ℂ) * ∑' k,
      ((∑' u, ∑' v, ℓ k x u * ρ (u, v) * star (ℓ k y v)) -
        (1 / 2 : ℂ) * ∑' z, (∑' w, star (ℓ k w x) * ℓ k w z) * ρ (z, y) -
        (1 / 2 : ℂ) * ∑' z, ρ (x, z) * (∑' w, star (ℓ k w z) * ℓ k w y))

/-- A finite-support matrix has rank one exactly when it is nonzero and all its two-by-two minors vanish. -/
def KlausenLattice.IsRankOne (ℓ : ℤ → ℤ → ℤ → ℂ) : Prop :=
  ∀ k, (∃ x y, ℓ k x y ≠ 0) ∧
    ∀ x x' y y', ℓ k x y * ℓ k x' y' = ℓ k x y' * ℓ k x' y

/-- Klausen, arXiv:2206.09879v3, §6.2, fourth bullet. -/
def wishpool_target_prop : Prop :=
  ∀ (r : ℕ) (g : ℝ) (h : ℤ → ℤ → ℂ) (ℓ : ℤ → ℤ → ℤ → ℂ),
    0 < g →
    (∀ x y, h x y = star (h y x)) →
    KlausenLattice.IsFiniteRange r h ℓ →
    KlausenLattice.IsTranslationInvariant h ℓ →
    KlausenLattice.IsRankOne ℓ →
    ∃ t : KlausenLattice.KernelSpace →L[ℂ] KlausenLattice.KernelSpace,
      (∀ ρ : KlausenLattice.KernelSpace, ∀ x y,
        t ρ (x, y) = KlausenLattice.lindbladEntry g h ℓ ρ x y) ∧
      (0 : ℂ) ∈ spectrum ℂ t
