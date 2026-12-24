import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨0, .zero, .one, .left, .right⟩,
  ⟨1, .one, .blank, .stay, .stay⟩,
  ⟨1, .blank, .blank, .left, .stay⟩,
  ⟨4, .blank, .one, .stay, .right⟩,
  ⟨5, .zero, .blank, .stay, .stay⟩,
  ⟨0, .one, .blank, .stay, .left⟩,
  ⟨4, .blank, .one, .stay, .left⟩,
  ⟨1, .one, .blank, .left, .right⟩,
  ⟨4, .one, .one, .left, .left⟩,
  ⟨5, .blank, .blank, .right, .stay⟩,
  ⟨4, .one, .blank, .stay, .right⟩,
  ⟨1, .blank, .blank, .right, .right⟩,
  ⟨1, .one, .blank, .stay, .stay⟩,
  ⟨0, .zero, .one, .left, .right⟩,
  ⟨3, .blank, .one, .left, .left⟩,
  ⟨1, .one, .blank, .left, .stay⟩,
  ⟨4, .one, .zero, .stay, .left⟩,
  ⟨5, .zero, .zero, .left, .right⟩,
  ⟨0, .zero, .one, .right, .right⟩,
  ⟨0, .blank, .blank, .right, .left⟩,
  ⟨5, .blank, .one, .left, .stay⟩,
  ⟨0, .zero, .blank, .right, .left⟩,
  ⟨4, .zero, .zero, .left, .stay⟩,
  ⟨5, .blank, .one, .left, .right⟩,
  ⟨1, .blank, .one, .stay, .stay⟩,
  ⟨3, .zero, .one, .right, .right⟩,
  ⟨0, .zero, .one, .left, .left⟩,
  ⟨2, .one, .one, .right, .left⟩,
  ⟨3, .blank, .blank, .right, .left⟩,
  ⟨5, .zero, .zero, .left, .stay⟩,
  ⟨2, .zero, .one, .right, .left⟩,
  ⟨5, .blank, .blank, .left, .stay⟩,
  ⟨2, .zero, .one, .right, .right⟩,
  ⟨5, .zero, .blank, .left, .right⟩,
  ⟨4, .one, .blank, .left, .stay⟩,
  ⟨3, .one, .blank, .left, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
