open import CS242Lib
open import Naturals

plus-ident-l : (n : ℕ) → Eq (plus zero n) n
plus-ident-l n = refl

suc-suc : (n m : ℕ) → Eq (plus (suc n) m) (suc (plus n m))
suc-suc n m = refl

plus-comm : (n m : ℕ) → Eq (plus n m) (plus m n)
plus-comm n m = refl
