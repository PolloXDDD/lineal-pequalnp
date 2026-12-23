import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨2, .blank, .blank, .right, .left⟩,
  ⟨5, .one, .blank, .right, .right⟩,
  ⟨1, .one, .zero, .left, .left⟩,
  ⟨2, .one, .one, .left, .left⟩,
  ⟨0, .one, .one, .right, .right⟩,
  ⟨0, .one, .zero, .right, .right⟩,
  ⟨1, .one, .blank, .right, .stay⟩,
  ⟨2, .blank, .one, .left, .left⟩,
  ⟨2, .blank, .one, .stay, .right⟩,
  ⟨3, .zero, .blank, .left, .right⟩,
  ⟨1, .one, .zero, .left, .right⟩,
  ⟨0, .blank, .blank, .right, .stay⟩,
  ⟨4, .one, .blank, .stay, .right⟩,
  ⟨5, .blank, .one, .stay, .right⟩,
  ⟨3, .blank, .one, .stay, .left⟩,
  ⟨2, .blank, .one, .right, .right⟩,
  ⟨0, .one, .one, .left, .right⟩,
  ⟨2, .blank, .blank, .stay, .stay⟩,
  ⟨1, .zero, .one, .right, .stay⟩,
  ⟨2, .blank, .blank, .stay, .left⟩,
  ⟨4, .blank, .one, .stay, .stay⟩,
  ⟨0, .blank, .zero, .right, .right⟩,
  ⟨2, .one, .blank, .stay, .stay⟩,
  ⟨4, .blank, .zero, .right, .stay⟩,
  ⟨0, .blank, .blank, .right, .stay⟩,
  ⟨2, .blank, .blank, .right, .stay⟩,
  ⟨1, .one, .blank, .right, .left⟩,
  ⟨3, .zero, .zero, .right, .left⟩,
  ⟨1, .zero, .one, .stay, .right⟩,
  ⟨5, .zero, .one, .right, .left⟩,
  ⟨1, .blank, .blank, .right, .left⟩,
  ⟨1, .zero, .blank, .right, .right⟩,
  ⟨0, .zero, .zero, .stay, .stay⟩,
  ⟨4, .one, .zero, .left, .right⟩,
  ⟨5, .one, .one, .right, .stay⟩,
  ⟨1, .zero, .blank, .stay, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
