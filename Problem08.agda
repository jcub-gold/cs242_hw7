open import SKI
open import Problem07

reduce-imp-par : {e₁ e₂ : Term}
  → Reduces e₁ e₂
  → ParReduces e₁ e₂
reduce-imp-par βS = par-βS
reduce-imp-par βK = par-βK
reduce-imp-par βI = par-βI
reduce-imp-par (ξ₁ p) = par-ξ (reduce-imp-par p) par-refl
reduce-imp-par (ξ₂ p) = par-ξ par-refl (reduce-imp-par p)

reduces*-imp-par* : {e₁ e₂ : Term}
  → Reduces* e₁ e₂
  → ParReduces* e₁ e₂
reduces*-imp-par* done = par-done
reduces*-imp-par* (step p q) = par-step (reduce-imp-par p) (reduces*-imp-par* q)

-- Note that e₁ >> e₂ DOES NOT imply e₁ —→ e₂. After all, >> is allowed to perform
-- multiple reductions as long as they are in independent subtrees.
par-imp-reduces* : ∀ {e₁ e₂}
  → ParReduces e₁ e₂
  → Reduces* e₁ e₂
par-imp-reduces* par-βS = step βS done
par-imp-reduces* par-βK = step βK done
par-imp-reduces* par-βI = step βI done
par-imp-reduces* (par-ξ p q) = reduces*-trans (·e-cong (par-imp-reduces* p)) (e·-cong (par-imp-reduces* q))
par-imp-reduces* par-refl = done

par*-imp-reduces* : ∀ {e₁ e₂}
  → ParReduces* e₁ e₂
  → Reduces* e₁ e₂
par*-imp-reduces* par-done = done
par*-imp-reduces* (par-step p q) = reduces*-trans (par-imp-reduces* p) (par*-imp-reduces* q)
