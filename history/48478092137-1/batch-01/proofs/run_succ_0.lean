import Omega.Machine
open Omega
set_option maxHeartbeats 200000
theorem run_succ : ∀ (m : Machine) (n : Nat) (s : Config), run m (n+1) s = run m n (step m s) := by
  intros; rfl
#print axioms run_succ
