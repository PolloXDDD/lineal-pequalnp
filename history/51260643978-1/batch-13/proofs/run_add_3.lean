import Omega.Machine
open Omega
set_option maxHeartbeats 200000
theorem run_add : ∀ (m : Machine) (a b : Nat) (s : Config), run m (a+b) s = run m b (run m a s) := by
  intro m a; induction a with | zero => simp [run] | succ a ih => intro b s; simpa [Nat.succ_add, run] using ih b (step m s)
#print axioms run_add
