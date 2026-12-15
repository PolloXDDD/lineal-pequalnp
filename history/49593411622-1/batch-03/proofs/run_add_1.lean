import Omega.Machine
open Omega
set_option maxHeartbeats 200000
theorem run_add : ∀ (m : Machine) (a b : Nat) (s : Config), run m (a+b) s = run m b (run m a s) := by
  intros; simp [run]
#print axioms run_add
