import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨1, .one, .blank, .stay, .stay⟩,
  ⟨3, .zero, .one, .stay, .right⟩,
  ⟨2, .blank, .one, .stay, .left⟩,
  ⟨1, .blank, .zero, .right, .left⟩,
  ⟨3, .zero, .zero, .right, .stay⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨5, .one, .zero, .right, .stay⟩,
  ⟨3, .zero, .one, .left, .right⟩,
  ⟨3, .blank, .one, .left, .left⟩,
  ⟨2, .zero, .blank, .stay, .stay⟩,
  ⟨3, .blank, .blank, .left, .stay⟩,
  ⟨3, .zero, .zero, .right, .left⟩,
  ⟨5, .zero, .blank, .right, .right⟩,
  ⟨2, .one, .blank, .stay, .stay⟩,
  ⟨1, .blank, .zero, .right, .stay⟩,
  ⟨4, .blank, .one, .left, .stay⟩,
  ⟨1, .zero, .zero, .left, .stay⟩,
  ⟨0, .one, .one, .stay, .stay⟩,
  ⟨4, .one, .one, .right, .stay⟩,
  ⟨0, .blank, .one, .right, .stay⟩,
  ⟨4, .blank, .blank, .left, .right⟩,
  ⟨0, .zero, .blank, .right, .left⟩,
  ⟨0, .blank, .one, .right, .right⟩,
  ⟨2, .one, .zero, .left, .left⟩,
  ⟨0, .blank, .one, .left, .left⟩,
  ⟨3, .one, .zero, .left, .right⟩,
  ⟨5, .one, .blank, .stay, .right⟩,
  ⟨2, .zero, .zero, .right, .right⟩,
  ⟨1, .zero, .blank, .stay, .stay⟩,
  ⟨3, .zero, .one, .stay, .right⟩,
  ⟨3, .one, .blank, .left, .right⟩,
  ⟨0, .zero, .zero, .stay, .stay⟩,
  ⟨0, .blank, .zero, .right, .stay⟩,
  ⟨3, .one, .one, .right, .right⟩,
  ⟨1, .zero, .blank, .stay, .right⟩,
  ⟨1, .blank, .zero, .left, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
