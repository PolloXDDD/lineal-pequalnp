import Std
namespace Omega
abbrev Formula := List (List (Nat × Bool))
def eval (a : Nat → Bool) (f : Formula) : Bool :=
  f.all (fun c => c.any (fun l => a l.1 == l.2))
def Sat (f : Formula) : Prop := ∃ a : Nat → Bool, eval a f = true
-- Abstract interface only; a concrete tape semantics and encoding are still required.
structure Candidate where
  decide : Formula → Bool
  cost : Formula → Nat
def Correct (m : Candidate) : Prop := ∀ f, m.decide f = true ↔ Sat f
def Linear (m : Candidate) (size : Formula → Nat) : Prop :=
  ∃ c d : Nat, ∀ f, m.cost f ≤ c * size f + d
end Omega
