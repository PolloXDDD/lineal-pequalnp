import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨5, .blank, .one, .stay, .stay⟩,
  ⟨0, .blank, .blank, .left, .left⟩,
  ⟨5, .zero, .one, .right, .stay⟩,
  ⟨5, .one, .blank, .stay, .stay⟩,
  ⟨2, .one, .zero, .stay, .right⟩,
  ⟨2, .blank, .zero, .stay, .right⟩,
  ⟨3, .one, .blank, .left, .left⟩,
  ⟨0, .blank, .one, .left, .right⟩,
  ⟨0, .blank, .blank, .stay, .stay⟩,
  ⟨2, .zero, .zero, .stay, .stay⟩,
  ⟨1, .one, .one, .left, .stay⟩,
  ⟨0, .blank, .zero, .stay, .left⟩,
  ⟨2, .blank, .blank, .left, .stay⟩,
  ⟨1, .one, .one, .right, .left⟩,
  ⟨1, .zero, .blank, .left, .right⟩,
  ⟨5, .one, .blank, .stay, .right⟩,
  ⟨2, .one, .one, .left, .stay⟩,
  ⟨2, .one, .zero, .stay, .stay⟩,
  ⟨0, .one, .blank, .left, .right⟩,
  ⟨1, .blank, .zero, .right, .left⟩,
  ⟨3, .one, .one, .right, .stay⟩,
  ⟨1, .one, .zero, .left, .stay⟩,
  ⟨3, .zero, .one, .stay, .stay⟩,
  ⟨4, .blank, .blank, .stay, .right⟩,
  ⟨4, .one, .zero, .right, .right⟩,
  ⟨5, .blank, .zero, .stay, .right⟩,
  ⟨0, .zero, .one, .right, .left⟩,
  ⟨0, .one, .blank, .right, .right⟩,
  ⟨4, .blank, .one, .right, .left⟩,
  ⟨3, .blank, .blank, .left, .right⟩,
  ⟨1, .blank, .blank, .right, .right⟩,
  ⟨1, .blank, .one, .right, .stay⟩,
  ⟨3, .blank, .zero, .right, .right⟩,
  ⟨3, .zero, .zero, .stay, .right⟩,
  ⟨2, .blank, .one, .right, .stay⟩,
  ⟨3, .blank, .blank, .stay, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
