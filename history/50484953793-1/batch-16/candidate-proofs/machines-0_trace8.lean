import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨3, .zero, .zero, .right, .right⟩,
  ⟨3, .one, .one, .left, .right⟩,
  ⟨4, .zero, .zero, .stay, .right⟩,
  ⟨0, .blank, .zero, .right, .right⟩,
  ⟨4, .zero, .one, .right, .left⟩,
  ⟨0, .blank, .blank, .right, .right⟩,
  ⟨2, .zero, .zero, .right, .left⟩,
  ⟨2, .zero, .blank, .right, .stay⟩,
  ⟨2, .zero, .zero, .left, .left⟩,
  ⟨3, .zero, .blank, .stay, .stay⟩,
  ⟨4, .blank, .zero, .right, .left⟩,
  ⟨4, .zero, .blank, .right, .right⟩,
  ⟨3, .one, .one, .stay, .right⟩,
  ⟨2, .one, .one, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨1, .zero, .blank, .left, .stay⟩,
  ⟨1, .zero, .blank, .stay, .right⟩,
  ⟨0, .blank, .blank, .right, .stay⟩,
  ⟨5, .blank, .one, .left, .right⟩,
  ⟨3, .one, .blank, .left, .left⟩,
  ⟨5, .blank, .zero, .stay, .right⟩,
  ⟨1, .zero, .one, .stay, .left⟩,
  ⟨0, .blank, .blank, .left, .left⟩,
  ⟨3, .zero, .zero, .left, .right⟩,
  ⟨3, .blank, .one, .right, .stay⟩,
  ⟨2, .zero, .zero, .right, .stay⟩,
  ⟨2, .zero, .blank, .left, .right⟩,
  ⟨1, .one, .blank, .left, .right⟩,
  ⟨1, .zero, .zero, .left, .left⟩,
  ⟨3, .one, .zero, .right, .left⟩,
  ⟨1, .zero, .blank, .right, .stay⟩,
  ⟨0, .blank, .one, .right, .right⟩,
  ⟨1, .blank, .zero, .right, .stay⟩,
  ⟨2, .zero, .zero, .left, .stay⟩,
  ⟨4, .one, .blank, .right, .left⟩,
  ⟨3, .blank, .one, .stay, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
