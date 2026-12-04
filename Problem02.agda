open import CS242Lib
open import Naturals

leq-refl : (n : ℕ) → Leq n n
leq-refl zero = leq-zn-evidence
leq-refl (suc m) = leq-ss-evidence (leq-refl m)

leq-suc : {n m : ℕ} → Leq n m → Leq n (suc m)
leq-suc leq-zn-evidence = leq-zn-evidence
leq-suc (leq-ss-evidence p) = leq-ss-evidence (leq-suc p)

leq-plus : (n m k : ℕ) → Leq n m → Leq n (plus m k)
leq-plus n m zero p = p
leq-plus n m (suc k-1) p = leq-suc (leq-plus n m k-1 p)

leq-cong : (n m k : ℕ) → Leq n m → Leq (plus n k) (plus m k)
leq-cong n m zero p = p
leq-cong n m (suc k-1) p = leq-ss-evidence (leq-cong n m k-1 p)
