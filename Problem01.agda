open import CS242Lib
open import Naturals

plus-ident-l : (n : ℕ) → Eq (plus zero n) n
plus-ident-l zero = refl
plus-ident-l (suc m) = cong suc (plus-ident-l m)

suc-suc : (n m : ℕ) → Eq (plus (suc n) m) (suc (plus n m))
suc-suc n zero = refl
suc-suc n (suc k) = cong suc (suc-suc n k)

plus-comm : (n m : ℕ) → Eq (plus n m) (plus m n)
plus-comm n zero = sym (plus-ident-l n)
plus-comm n (suc k) = trans (cong suc (plus-comm n k)) (sym (suc-suc k n))
