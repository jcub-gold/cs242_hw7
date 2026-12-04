open import CS242Lib
open import Logic

deMorgan : {P Q : Set} → not (Sum P Q) → Prod (not P) (not Q)
deMorgan x = prod (λ p → x (inj₁ p)) (λ q → x (inj₂ q))

not-not-not-elim : {P : Set} → not (not (not P)) → not P
not-not-not-elim f x = f (λ np → np x)

emIrrefutable : {P : Set} → not (not (Sum P (not P)))
emIrrefutable x = x (inj₂ (λ p → x (inj₁ p)))