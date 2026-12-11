import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨5, .blank, .blank, .stay, .right⟩,
  ⟨5, .zero, .blank, .left, .stay⟩,
  ⟨2, .blank, .zero, .left, .left⟩,
  ⟨4, .blank, .zero, .right, .stay⟩,
  ⟨1, .one, .one, .stay, .left⟩,
  ⟨5, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .right, .right⟩,
  ⟨3, .zero, .blank, .stay, .right⟩,
  ⟨0, .blank, .zero, .right, .stay⟩,
  ⟨2, .zero, .blank, .stay, .right⟩,
  ⟨2, .one, .blank, .left, .stay⟩,
  ⟨3, .one, .one, .stay, .left⟩,
  ⟨0, .zero, .zero, .stay, .right⟩,
  ⟨2, .blank, .zero, .right, .right⟩,
  ⟨2, .blank, .zero, .right, .right⟩,
  ⟨1, .one, .blank, .stay, .left⟩,
  ⟨3, .blank, .zero, .right, .right⟩,
  ⟨4, .zero, .blank, .right, .right⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .one, .blank, .left, .stay⟩,
  ⟨5, .one, .blank, .stay, .stay⟩,
  ⟨3, .one, .blank, .left, .right⟩,
  ⟨3, .zero, .one, .right, .left⟩,
  ⟨3, .zero, .one, .right, .right⟩,
  ⟨0, .one, .one, .right, .right⟩,
  ⟨5, .blank, .zero, .right, .right⟩,
  ⟨3, .blank, .one, .right, .right⟩,
  ⟨1, .zero, .one, .left, .left⟩,
  ⟨1, .blank, .zero, .right, .left⟩,
  ⟨4, .blank, .zero, .right, .left⟩,
  ⟨3, .one, .zero, .right, .left⟩,
  ⟨1, .blank, .blank, .right, .left⟩,
  ⟨5, .blank, .zero, .right, .stay⟩,
  ⟨3, .one, .blank, .left, .left⟩,
  ⟨0, .one, .zero, .stay, .stay⟩,
  ⟨4, .zero, .blank, .stay, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
