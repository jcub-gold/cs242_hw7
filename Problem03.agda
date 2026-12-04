open import CS242Lib
open import Naturals



leq?-ss-helper : {n m : ℕ} → Dec (Leq n m) → Dec (Leq (suc n) (suc m))
leq?-ss-helper (yes p)  = yes (leq-ss-evidence p)
leq?-ss-helper (no  np) = no (λ { (leq-ss-evidence q) → np q })

leq? : (n m : ℕ) → Dec (Leq n m)
leq? zero m = yes leq-zn-evidence
leq? (suc n-1) zero = no (λ ())
leq? (suc n-1) (suc m-1) = leq?-ss-helper (leq? n-1 m-1)
