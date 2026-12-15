import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨3, .one, .one, .right, .left⟩,
  ⟨3, .blank, .zero, .right, .stay⟩,
  ⟨0, .one, .one, .stay, .left⟩,
  ⟨2, .blank, .blank, .left, .stay⟩,
  ⟨5, .zero, .blank, .right, .left⟩,
  ⟨5, .one, .zero, .left, .left⟩,
  ⟨1, .blank, .zero, .right, .stay⟩,
  ⟨0, .zero, .one, .right, .right⟩,
  ⟨0, .blank, .one, .stay, .stay⟩,
  ⟨0, .one, .one, .stay, .right⟩,
  ⟨0, .zero, .one, .stay, .stay⟩,
  ⟨5, .one, .blank, .right, .left⟩,
  ⟨3, .zero, .blank, .right, .left⟩,
  ⟨2, .one, .one, .left, .left⟩,
  ⟨0, .blank, .one, .right, .right⟩,
  ⟨0, .one, .one, .stay, .stay⟩,
  ⟨5, .one, .one, .right, .stay⟩,
  ⟨1, .one, .blank, .left, .stay⟩,
  ⟨0, .one, .one, .right, .left⟩,
  ⟨5, .one, .one, .stay, .right⟩,
  ⟨2, .zero, .blank, .right, .left⟩,
  ⟨2, .one, .one, .left, .stay⟩,
  ⟨1, .one, .one, .right, .left⟩,
  ⟨3, .one, .one, .right, .left⟩,
  ⟨5, .blank, .blank, .left, .left⟩,
  ⟨4, .zero, .blank, .left, .left⟩,
  ⟨5, .one, .one, .left, .left⟩,
  ⟨0, .one, .one, .left, .stay⟩,
  ⟨5, .zero, .blank, .stay, .right⟩,
  ⟨5, .one, .one, .stay, .stay⟩,
  ⟨2, .one, .zero, .left, .right⟩,
  ⟨3, .one, .zero, .left, .left⟩,
  ⟨0, .zero, .blank, .right, .right⟩,
  ⟨2, .one, .one, .right, .right⟩,
  ⟨2, .one, .zero, .left, .stay⟩,
  ⟨5, .blank, .blank, .right, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
