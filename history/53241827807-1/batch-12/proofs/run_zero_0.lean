import Omega.Machine
open Omega
set_option maxHeartbeats 200000
theorem run_zero : ∀ (m : Machine) (s : Config), run m 0 s = s := by
  intros; rfl
#print axioms run_zero
