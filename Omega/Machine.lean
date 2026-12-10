import Omega.Spec
namespace Omega
-- Two tapes, binary alphabet with blank, finite transition table.
inductive Sym where | blank | zero | one deriving DecidableEq, Inhabited
inductive Dir where | left | stay | right deriving DecidableEq, Inhabited
structure Tape where
  left : List Sym := []
  head : Sym := .blank
  right : List Sym := []
def Tape.move (t : Tape) (s : Sym) (d : Dir) : Tape :=
  match d with
  | .stay => { t with head := s }
  | .left => ⟨t.left.drop 1, t.left.headD .blank, s :: t.right⟩
  | .right => ⟨s :: t.left, t.right.headD .blank, t.right.drop 1⟩
structure Config where
  state : Nat
  a : Tape
  b : Tape
structure Rule where
  next : Nat
  wa : Sym
  wb : Sym
  da : Dir
  db : Dir
abbrev Machine := Nat → Sym → Sym → Rule
def step (m : Machine) (s : Config) : Config :=
  let r := m s.state s.a.head s.b.head
  ⟨r.next, s.a.move r.wa r.da, s.b.move r.wb r.db⟩
def run (m : Machine) : Nat → Config → Config
  | 0, s => s
  | n+1, s => run m n (step m s)
def halted (s : Config) : Prop := s.state = 0 ∨ s.state = 1
def initial (bits : List Sym) : Config :=
  ⟨2, ⟨[], bits.headD .blank, bits.drop 1⟩, {}⟩
-- Explicit encoding is a separate obligation.
def Target (encode : Formula → List Sym) (m : Machine) : Prop :=
  ∃ c d : Nat, ∀ f : Formula, ∃ t : Nat,
    t ≤ c * (encode f).length + d ∧
    halted (run m t (initial (encode f))) ∧
    ((run m t (initial (encode f))).state = 1 ↔ Sat f)
end Omega
