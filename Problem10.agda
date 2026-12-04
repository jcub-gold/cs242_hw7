open import CS242Lib
open import SKI
open import Problem08
open import Problem09

strip : {e e₁ e₂ : Term}
  → ParReduces e e₁
  → ParReduces* e e₂
  → Σ Term (λ e' → (Prod (ParReduces* e₁ e') (ParReduces e₂ e')))
strip x par-done = some _ (prod par-done x)
strip x (par-step y₁ y₂) =
  let dm = diamond x y₁
      rc = strip (proj₂ (Σ-proj₂ dm)) y₂
  in some (Σ-proj₁ rc)
          (prod (par-step (proj₁ (Σ-proj₂ dm)) (proj₁ (Σ-proj₂ rc)))
                (proj₂ (Σ-proj₂ rc)))

par-confluence : {e e₁ e₂ : Term}
  → ParReduces* e e₁
  → ParReduces* e e₂
  → Σ Term (λ e' → (Prod (ParReduces* e₁ e') (ParReduces* e₂ e')))
par-confluence par-done y = some _ (prod y par-done)
par-confluence (par-step x₁ x₂) y =
  let st = strip x₁ y
      rc = par-confluence x₂ (proj₁ (Σ-proj₂ st))
  in some (Σ-proj₁ rc)
          (prod (proj₁ (Σ-proj₂ rc))
                (par-step (proj₂ (Σ-proj₂ st)) (proj₂ (Σ-proj₂ rc))))

confluence : {e e₁ e₂ : Term}
  → Reduces* e e₁
  → Reduces* e e₂
  → Σ Term (λ e' → (Prod (Reduces* e₁ e') (Reduces* e₂ e')))
confluence x y =
  let pc = par-confluence (reduces*-imp-par* x) (reduces*-imp-par* y)
  in some (Σ-proj₁ pc)
          (prod (par*-imp-reduces* (proj₁ (Σ-proj₂ pc)))
                (par*-imp-reduces* (proj₂ (Σ-proj₂ pc))))