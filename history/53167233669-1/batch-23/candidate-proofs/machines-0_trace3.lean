import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨5, .zero, .blank, .left, .left⟩,
  ⟨1, .blank, .zero, .left, .left⟩,
  ⟨3, .one, .one, .right, .left⟩,
  ⟨4, .one, .blank, .left, .left⟩,
  ⟨3, .blank, .zero, .left, .right⟩,
  ⟨5, .blank, .blank, .right, .left⟩,
  ⟨0, .blank, .one, .stay, .left⟩,
  ⟨0, .zero, .blank, .left, .right⟩,
  ⟨1, .zero, .blank, .left, .stay⟩,
  ⟨4, .zero, .one, .stay, .left⟩,
  ⟨0, .zero, .blank, .left, .stay⟩,
  ⟨5, .blank, .one, .right, .right⟩,
  ⟨0, .blank, .blank, .right, .left⟩,
  ⟨2, .one, .zero, .right, .left⟩,
  ⟨2, .blank, .one, .right, .stay⟩,
  ⟨4, .zero, .one, .right, .left⟩,
  ⟨4, .one, .blank, .left, .right⟩,
  ⟨3, .blank, .one, .stay, .left⟩,
  ⟨4, .one, .blank, .stay, .right⟩,
  ⟨1, .blank, .blank, .left, .stay⟩,
  ⟨1, .zero, .one, .left, .stay⟩,
  ⟨5, .one, .one, .stay, .left⟩,
  ⟨1, .blank, .one, .right, .left⟩,
  ⟨4, .one, .zero, .stay, .right⟩,
  ⟨3, .zero, .blank, .right, .right⟩,
  ⟨1, .blank, .zero, .left, .left⟩,
  ⟨2, .one, .zero, .right, .stay⟩,
  ⟨1, .zero, .one, .left, .left⟩,
  ⟨3, .zero, .zero, .left, .left⟩,
  ⟨3, .one, .zero, .stay, .right⟩,
  ⟨5, .one, .zero, .left, .left⟩,
  ⟨3, .one, .blank, .stay, .left⟩,
  ⟨5, .zero, .zero, .right, .left⟩,
  ⟨0, .one, .one, .stay, .right⟩,
  ⟨1, .blank, .zero, .right, .left⟩,
  ⟨0, .zero, .one, .right, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
