import Omega.Spec
namespace Omega
inductive Sym where | zero | one | blank deriving DecidableEq, Inhabited
inductive Dir where | left | stay | right deriving DecidableEq, Inhabited
def Sym.idx : Sym → Nat | .zero => 0 | .one => 1 | .blank => 2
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
  deriving Inhabited
structure Machine where
  states : Nat
  rules : List Rule
def WellFormed (m : Machine) : Prop :=
  0 < m.states ∧ m.rules.length = m.states * 9 ∧
    m.rules.all (fun r => decide (r.next < m.states + 2)) = true
def step (m : Machine) (s : Config) : Config :=
  if s.state < 2 then s else
    let r := m.rules[(s.state-2)*9+s.a.head.idx*3+s.b.head.idx]?.getD default
    ⟨r.next, s.a.move r.wa r.da, s.b.move r.wb r.db⟩
def run (m : Machine) : Nat → Config → Config
  | 0, s => s
  | n+1, s => run m n (step m s)
def halted (s : Config) : Prop := s.state = 0 ∨ s.state = 1
def initial (bits : List Sym) : Config :=
  ⟨2, ⟨[], bits.headD .blank, bits.drop 1⟩, {}⟩
def bit (b : Bool) : Sym := if b then .one else .zero
def encodeNat (n : Nat) : List Sym :=
  let k := n.log2 + 1
  List.replicate k .one ++ [.zero] ++ (List.range k).map (fun i => bit (n.testBit i))
def encodeClause (c : List (Nat × Bool)) : List Sym :=
  c.flatMap (fun l => [.one, bit l.2] ++ encodeNat l.1) ++ [.zero]
def encode (f : Formula) : List Sym :=
  f.flatMap (fun c => .one :: encodeClause c) ++ [.zero]
def final (m : Machine) (c d : Nat) (f : Formula) : Config :=
  run m (c * (encode f).length + d) (initial (encode f))
def Target (m : Machine) : Prop :=
  WellFormed m ∧ ∃ c d : Nat, ∀ f : Formula,
    halted (final m c d f) ∧ ((final m c d f).state = 1 ↔ Sat f)
end Omega
