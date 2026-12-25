import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨0, .zero, .blank, .stay, .left⟩,
  ⟨0, .blank, .zero, .left, .stay⟩,
  ⟨2, .blank, .zero, .left, .left⟩,
  ⟨0, .zero, .blank, .right, .stay⟩,
  ⟨2, .blank, .one, .left, .left⟩,
  ⟨2, .blank, .zero, .stay, .right⟩,
  ⟨0, .blank, .one, .right, .stay⟩,
  ⟨3, .zero, .zero, .left, .left⟩,
  ⟨3, .blank, .one, .stay, .stay⟩,
  ⟨2, .zero, .zero, .stay, .left⟩,
  ⟨3, .zero, .zero, .left, .stay⟩,
  ⟨0, .zero, .zero, .stay, .stay⟩,
  ⟨2, .zero, .one, .stay, .stay⟩,
  ⟨2, .blank, .blank, .stay, .right⟩,
  ⟨0, .blank, .one, .stay, .stay⟩,
  ⟨3, .zero, .one, .left, .left⟩,
  ⟨2, .blank, .one, .stay, .left⟩,
  ⟨3, .one, .zero, .right, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
