open import SKI

·e-cong : {e₁ e₁' e₂ : Term}
  → Reduces* e₁ e₁'
  → Reduces* (e₁ · e₂) (e₁' · e₂)
·e-cong done = done
·e-cong (step p q) = step (ξ₁ p) (·e-cong q)

e·-cong : {e₁ e₂ e₂' : Term}
  → Reduces* e₂ e₂'
  → Reduces* (e₁ · e₂) (e₁ · e₂')
e·-cong done = done
e·-cong (step p q) = step (ξ₂ p) (e·-cong q)

reduces*-trans : {e₁ e₂ e₃ : Term}
  → Reduces* e₁ e₂
  → Reduces* e₂ e₃
  → Reduces* e₁ e₃
reduces*-trans done p = p
reduces*-trans (step p q) m = step p (reduces*-trans q m)
