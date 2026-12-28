import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨4, .zero, .one, .stay, .left⟩,
  ⟨1, .zero, .one, .stay, .left⟩,
  ⟨0, .blank, .one, .stay, .left⟩,
  ⟨0, .zero, .zero, .left, .stay⟩,
  ⟨2, .blank, .blank, .left, .right⟩,
  ⟨0, .one, .blank, .stay, .left⟩,
  ⟨2, .one, .one, .left, .left⟩,
  ⟨5, .one, .blank, .left, .stay⟩,
  ⟨0, .zero, .blank, .left, .left⟩,
  ⟨1, .one, .one, .left, .left⟩,
  ⟨0, .blank, .one, .left, .stay⟩,
  ⟨0, .blank, .blank, .right, .left⟩,
  ⟨5, .blank, .blank, .left, .left⟩,
  ⟨5, .one, .blank, .left, .left⟩,
  ⟨5, .blank, .one, .stay, .stay⟩,
  ⟨2, .zero, .zero, .right, .stay⟩,
  ⟨5, .blank, .blank, .right, .stay⟩,
  ⟨3, .one, .blank, .stay, .stay⟩,
  ⟨4, .zero, .blank, .stay, .left⟩,
  ⟨3, .blank, .zero, .right, .left⟩,
  ⟨0, .zero, .blank, .right, .stay⟩,
  ⟨2, .one, .one, .right, .stay⟩,
  ⟨1, .one, .zero, .left, .right⟩,
  ⟨5, .blank, .blank, .stay, .right⟩,
  ⟨2, .blank, .zero, .right, .left⟩,
  ⟨5, .blank, .blank, .left, .right⟩,
  ⟨1, .zero, .one, .left, .left⟩,
  ⟨3, .zero, .zero, .left, .left⟩,
  ⟨3, .one, .blank, .stay, .left⟩,
  ⟨0, .one, .blank, .stay, .stay⟩,
  ⟨1, .blank, .blank, .left, .stay⟩,
  ⟨3, .zero, .blank, .left, .stay⟩,
  ⟨3, .zero, .zero, .right, .left⟩,
  ⟨5, .one, .zero, .right, .right⟩,
  ⟨2, .blank, .zero, .left, .stay⟩,
  ⟨0, .one, .zero, .left, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
