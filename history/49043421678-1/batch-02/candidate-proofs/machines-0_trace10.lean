import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨1, .blank, .blank, .right, .stay⟩,
  ⟨3, .zero, .blank, .right, .left⟩,
  ⟨3, .blank, .blank, .stay, .stay⟩,
  ⟨3, .zero, .one, .right, .right⟩,
  ⟨5, .one, .blank, .right, .stay⟩,
  ⟨0, .blank, .zero, .right, .left⟩,
  ⟨1, .blank, .blank, .stay, .stay⟩,
  ⟨0, .one, .zero, .left, .stay⟩,
  ⟨3, .one, .one, .left, .left⟩,
  ⟨3, .blank, .one, .left, .stay⟩,
  ⟨2, .blank, .one, .right, .left⟩,
  ⟨4, .blank, .blank, .left, .right⟩,
  ⟨0, .zero, .one, .stay, .stay⟩,
  ⟨0, .zero, .one, .right, .left⟩,
  ⟨1, .zero, .blank, .right, .stay⟩,
  ⟨3, .zero, .one, .stay, .right⟩,
  ⟨3, .blank, .blank, .right, .left⟩,
  ⟨0, .one, .zero, .right, .left⟩,
  ⟨0, .one, .blank, .right, .right⟩,
  ⟨1, .zero, .zero, .left, .left⟩,
  ⟨2, .blank, .one, .right, .right⟩,
  ⟨3, .one, .blank, .stay, .left⟩,
  ⟨1, .zero, .blank, .stay, .stay⟩,
  ⟨0, .one, .one, .stay, .right⟩,
  ⟨0, .zero, .one, .right, .right⟩,
  ⟨2, .one, .one, .stay, .right⟩,
  ⟨5, .zero, .one, .left, .right⟩,
  ⟨2, .zero, .zero, .left, .stay⟩,
  ⟨4, .zero, .one, .stay, .stay⟩,
  ⟨3, .zero, .zero, .right, .stay⟩,
  ⟨0, .zero, .one, .right, .stay⟩,
  ⟨2, .zero, .blank, .right, .right⟩,
  ⟨0, .blank, .one, .right, .stay⟩,
  ⟨1, .zero, .blank, .right, .left⟩,
  ⟨0, .one, .one, .left, .right⟩,
  ⟨3, .zero, .blank, .right, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
