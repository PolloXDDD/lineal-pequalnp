import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨5, .one, .one, .left, .stay⟩,
  ⟨2, .one, .one, .left, .right⟩,
  ⟨5, .one, .one, .left, .left⟩,
  ⟨5, .blank, .one, .left, .stay⟩,
  ⟨3, .zero, .blank, .right, .stay⟩,
  ⟨0, .blank, .blank, .right, .stay⟩,
  ⟨1, .blank, .blank, .stay, .stay⟩,
  ⟨5, .zero, .blank, .left, .left⟩,
  ⟨2, .blank, .one, .right, .stay⟩,
  ⟨1, .zero, .blank, .stay, .right⟩,
  ⟨4, .blank, .one, .left, .stay⟩,
  ⟨3, .one, .zero, .left, .right⟩,
  ⟨0, .one, .one, .stay, .left⟩,
  ⟨1, .blank, .blank, .stay, .stay⟩,
  ⟨0, .one, .zero, .right, .left⟩,
  ⟨1, .blank, .blank, .stay, .left⟩,
  ⟨3, .zero, .blank, .right, .left⟩,
  ⟨4, .zero, .one, .right, .right⟩,
  ⟨2, .one, .one, .right, .stay⟩,
  ⟨0, .zero, .blank, .right, .right⟩,
  ⟨1, .blank, .blank, .right, .left⟩,
  ⟨4, .blank, .one, .right, .left⟩,
  ⟨2, .blank, .blank, .stay, .right⟩,
  ⟨1, .zero, .zero, .stay, .left⟩,
  ⟨2, .blank, .zero, .left, .stay⟩,
  ⟨1, .zero, .blank, .right, .stay⟩,
  ⟨2, .blank, .one, .right, .right⟩,
  ⟨1, .blank, .blank, .left, .right⟩,
  ⟨3, .one, .blank, .left, .left⟩,
  ⟨3, .blank, .blank, .stay, .stay⟩,
  ⟨3, .blank, .one, .right, .left⟩,
  ⟨1, .zero, .blank, .right, .left⟩,
  ⟨3, .one, .zero, .right, .stay⟩,
  ⟨1, .blank, .one, .right, .stay⟩,
  ⟨2, .blank, .zero, .right, .stay⟩,
  ⟨1, .zero, .zero, .right, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
