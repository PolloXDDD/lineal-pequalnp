import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨3, .one, .blank, .left, .left⟩,
  ⟨2, .blank, .one, .right, .stay⟩,
  ⟨0, .blank, .zero, .stay, .left⟩,
  ⟨1, .blank, .blank, .left, .stay⟩,
  ⟨0, .one, .blank, .right, .left⟩,
  ⟨0, .blank, .blank, .left, .right⟩,
  ⟨3, .one, .one, .stay, .right⟩,
  ⟨2, .blank, .zero, .stay, .right⟩,
  ⟨5, .zero, .zero, .right, .right⟩,
  ⟨3, .zero, .zero, .stay, .left⟩,
  ⟨4, .zero, .one, .right, .stay⟩,
  ⟨3, .one, .blank, .right, .stay⟩,
  ⟨1, .blank, .zero, .stay, .right⟩,
  ⟨0, .zero, .blank, .right, .left⟩,
  ⟨5, .blank, .zero, .stay, .left⟩,
  ⟨1, .blank, .zero, .left, .left⟩,
  ⟨1, .one, .blank, .left, .right⟩,
  ⟨0, .zero, .one, .left, .stay⟩,
  ⟨2, .blank, .zero, .stay, .right⟩,
  ⟨0, .zero, .one, .right, .stay⟩,
  ⟨0, .zero, .blank, .right, .right⟩,
  ⟨2, .blank, .one, .left, .right⟩,
  ⟨4, .blank, .zero, .left, .left⟩,
  ⟨2, .zero, .one, .left, .right⟩,
  ⟨1, .zero, .one, .right, .left⟩,
  ⟨2, .blank, .blank, .left, .left⟩,
  ⟨5, .blank, .blank, .stay, .right⟩,
  ⟨1, .one, .blank, .stay, .left⟩,
  ⟨0, .blank, .blank, .stay, .right⟩,
  ⟨1, .blank, .zero, .stay, .right⟩,
  ⟨3, .one, .one, .left, .right⟩,
  ⟨4, .zero, .zero, .stay, .right⟩,
  ⟨1, .blank, .blank, .right, .right⟩,
  ⟨3, .blank, .one, .right, .stay⟩,
  ⟨0, .blank, .one, .stay, .stay⟩,
  ⟨2, .blank, .blank, .right, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
