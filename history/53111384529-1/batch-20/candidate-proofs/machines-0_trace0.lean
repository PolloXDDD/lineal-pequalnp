import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨2, .zero, .one, .left, .right⟩,
  ⟨0, .one, .blank, .right, .left⟩,
  ⟨3, .zero, .one, .right, .right⟩,
  ⟨2, .zero, .blank, .right, .stay⟩,
  ⟨0, .blank, .one, .left, .stay⟩,
  ⟨0, .one, .blank, .left, .stay⟩,
  ⟨1, .one, .one, .left, .right⟩,
  ⟨1, .zero, .one, .left, .right⟩,
  ⟨1, .blank, .one, .left, .right⟩,
  ⟨2, .one, .blank, .right, .left⟩,
  ⟨0, .blank, .one, .stay, .right⟩,
  ⟨0, .one, .blank, .right, .left⟩,
  ⟨3, .one, .zero, .stay, .right⟩,
  ⟨0, .zero, .blank, .stay, .left⟩,
  ⟨4, .zero, .zero, .left, .stay⟩,
  ⟨4, .blank, .blank, .stay, .left⟩,
  ⟨0, .zero, .one, .left, .left⟩,
  ⟨5, .one, .blank, .right, .right⟩,
  ⟨2, .one, .one, .left, .right⟩,
  ⟨5, .blank, .zero, .left, .left⟩,
  ⟨0, .one, .one, .stay, .left⟩,
  ⟨2, .blank, .blank, .left, .left⟩,
  ⟨2, .blank, .blank, .stay, .left⟩,
  ⟨5, .blank, .blank, .right, .right⟩,
  ⟨3, .one, .one, .stay, .left⟩,
  ⟨1, .zero, .one, .stay, .left⟩,
  ⟨0, .blank, .one, .left, .stay⟩,
  ⟨4, .blank, .one, .right, .right⟩,
  ⟨0, .blank, .zero, .left, .right⟩,
  ⟨5, .blank, .one, .left, .right⟩,
  ⟨0, .blank, .zero, .right, .stay⟩,
  ⟨2, .zero, .blank, .right, .stay⟩,
  ⟨2, .zero, .blank, .right, .right⟩,
  ⟨5, .blank, .zero, .right, .stay⟩,
  ⟨4, .blank, .one, .left, .left⟩,
  ⟨0, .blank, .zero, .right, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
