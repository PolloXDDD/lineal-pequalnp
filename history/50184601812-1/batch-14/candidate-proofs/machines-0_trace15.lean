import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨1, .blank, .zero, .left, .right⟩,
  ⟨4, .one, .blank, .left, .stay⟩,
  ⟨2, .zero, .one, .stay, .left⟩,
  ⟨3, .blank, .blank, .stay, .right⟩,
  ⟨0, .zero, .zero, .left, .right⟩,
  ⟨0, .blank, .zero, .right, .right⟩,
  ⟨1, .one, .zero, .left, .stay⟩,
  ⟨5, .one, .zero, .left, .right⟩,
  ⟨1, .one, .blank, .stay, .left⟩,
  ⟨3, .blank, .blank, .stay, .right⟩,
  ⟨0, .blank, .one, .right, .left⟩,
  ⟨2, .blank, .zero, .stay, .right⟩,
  ⟨1, .one, .one, .stay, .left⟩,
  ⟨1, .one, .one, .left, .right⟩,
  ⟨5, .one, .zero, .right, .left⟩,
  ⟨2, .one, .zero, .left, .left⟩,
  ⟨5, .one, .blank, .stay, .stay⟩,
  ⟨2, .one, .blank, .right, .left⟩,
  ⟨2, .blank, .blank, .stay, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨4, .zero, .one, .right, .stay⟩,
  ⟨2, .one, .zero, .left, .left⟩,
  ⟨2, .zero, .zero, .right, .left⟩,
  ⟨2, .blank, .blank, .right, .right⟩,
  ⟨1, .zero, .zero, .left, .left⟩,
  ⟨3, .blank, .blank, .left, .left⟩,
  ⟨2, .blank, .one, .left, .stay⟩,
  ⟨1, .blank, .zero, .right, .right⟩,
  ⟨2, .one, .zero, .left, .stay⟩,
  ⟨2, .one, .blank, .right, .right⟩,
  ⟨3, .zero, .one, .stay, .stay⟩,
  ⟨2, .one, .blank, .right, .left⟩,
  ⟨3, .one, .one, .stay, .left⟩,
  ⟨5, .one, .blank, .right, .stay⟩,
  ⟨3, .one, .zero, .left, .left⟩,
  ⟨0, .one, .blank, .stay, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
