import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨4, .blank, .one, .left, .left⟩,
  ⟨2, .zero, .blank, .right, .right⟩,
  ⟨2, .blank, .blank, .left, .left⟩,
  ⟨0, .one, .blank, .stay, .left⟩,
  ⟨2, .zero, .zero, .left, .left⟩,
  ⟨5, .zero, .one, .right, .right⟩,
  ⟨1, .blank, .blank, .stay, .left⟩,
  ⟨2, .zero, .one, .stay, .stay⟩,
  ⟨1, .blank, .one, .right, .stay⟩,
  ⟨5, .blank, .zero, .stay, .left⟩,
  ⟨4, .zero, .zero, .stay, .stay⟩,
  ⟨0, .blank, .blank, .right, .right⟩,
  ⟨5, .one, .one, .right, .right⟩,
  ⟨3, .blank, .blank, .left, .left⟩,
  ⟨1, .blank, .zero, .stay, .left⟩,
  ⟨1, .blank, .zero, .left, .stay⟩,
  ⟨5, .one, .one, .stay, .stay⟩,
  ⟨0, .blank, .one, .stay, .right⟩,
  ⟨3, .one, .blank, .stay, .right⟩,
  ⟨0, .zero, .one, .left, .right⟩,
  ⟨2, .one, .one, .right, .right⟩,
  ⟨5, .blank, .one, .right, .left⟩,
  ⟨3, .one, .one, .left, .left⟩,
  ⟨1, .one, .one, .left, .stay⟩,
  ⟨0, .zero, .one, .stay, .right⟩,
  ⟨1, .one, .zero, .stay, .right⟩,
  ⟨2, .blank, .blank, .right, .stay⟩,
  ⟨1, .zero, .zero, .left, .left⟩,
  ⟨2, .blank, .one, .right, .left⟩,
  ⟨1, .blank, .zero, .right, .left⟩,
  ⟨2, .one, .one, .stay, .right⟩,
  ⟨3, .blank, .blank, .stay, .left⟩,
  ⟨4, .blank, .one, .left, .stay⟩,
  ⟨0, .one, .one, .right, .left⟩,
  ⟨3, .one, .zero, .right, .right⟩,
  ⟨1, .zero, .zero, .right, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
