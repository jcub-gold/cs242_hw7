open import CS242Lib
open import SKI

diamond : {e e₁ e₂ : Term}
  → ParReduces e e₁
  → ParReduces e e₂
  → Σ Term (λ e' → Prod (ParReduces e₁ e') (ParReduces e₂ e'))

diamond par-refl q = some _ (prod q par-refl)
diamond p par-refl = some _ (prod par-refl p)

diamond par-βS par-βS = some _ (prod par-refl par-refl)
diamond par-βK par-βK = some _ (prod par-refl par-refl)
diamond par-βI par-βI = some _ (prod par-refl par-refl)

diamond par-βI (par-ξ par-refl pa) = some _ (prod pa par-βI)
diamond (par-ξ par-refl pa) par-βI = some _ (prod par-βI pa)

diamond par-βK (par-ξ par-refl pb) = some _ (prod par-refl par-βK)
diamond par-βK (par-ξ (par-ξ par-refl pa) pb) = some _ (prod pa par-βK)
diamond (par-ξ par-refl pb) par-βK = some _ (prod par-βK par-refl)
diamond (par-ξ (par-ξ par-refl pa) pb) par-βK = some _ (prod par-βK pa)

diamond par-βS (par-ξ par-refl pc) =
  some _ (prod (par-ξ (par-ξ par-refl pc) (par-ξ par-refl pc)) par-βS)
diamond par-βS (par-ξ (par-ξ par-refl pb) pc) =
  some _ (prod (par-ξ (par-ξ par-refl pc) (par-ξ pb pc)) par-βS)
diamond par-βS (par-ξ (par-ξ (par-ξ par-refl pa) pb) pc) =
  some _ (prod (par-ξ (par-ξ pa pc) (par-ξ pb pc)) par-βS)
diamond (par-ξ par-refl pc) par-βS =
  some _ (prod par-βS (par-ξ (par-ξ par-refl pc) (par-ξ par-refl pc)))
diamond (par-ξ (par-ξ par-refl pb) pc) par-βS =
  some _ (prod par-βS (par-ξ (par-ξ par-refl pc) (par-ξ pb pc)))
diamond (par-ξ (par-ξ (par-ξ par-refl pa) pb) pc) par-βS =
  some _ (prod par-βS (par-ξ (par-ξ pa pc) (par-ξ pb pc)))

diamond (par-ξ p₁ p₂) (par-ξ q₁ q₂) =
  let L = diamond p₁ q₁
      R = diamond p₂ q₂
  in some (Σ-proj₁ L · Σ-proj₁ R)
          (prod (par-ξ (proj₁ (Σ-proj₂ L)) (proj₁ (Σ-proj₂ R)))
                (par-ξ (proj₂ (Σ-proj₂ L)) (proj₂ (Σ-proj₂ R))))