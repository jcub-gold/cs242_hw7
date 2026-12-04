open import CS242Lib
open import Logic
open import Problem04

f₁ : em → implies-as-or
f₁ law P Q x = match (law P) (λ p → inj₂ (x p)) (λ np → inj₁ np)

f₂ : implies-as-or → em
f₂ law P = swap (law P P (λ p → p))

f₃ : em → peirce
f₃ law P Q x = match (law P) (λ p → p) (λ np → x (λ p → ⊥-elim (np p)))

f₄ : peirce → not-not-elim
f₄ law P x = law P ⊥ (λ np → ⊥-elim (x np))

f₅ : not-not-elim → em
f₅ law P = law (Sum P (not P)) emIrrefutable