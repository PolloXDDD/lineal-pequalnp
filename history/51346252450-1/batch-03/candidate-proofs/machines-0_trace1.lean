import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨5, .one, .one, .right, .left⟩,
  ⟨4, .zero, .zero, .left, .right⟩,
  ⟨1, .blank, .zero, .left, .stay⟩,
  ⟨4, .one, .blank, .left, .left⟩,
  ⟨3, .blank, .blank, .stay, .left⟩,
  ⟨0, .zero, .blank, .right, .stay⟩,
  ⟨2, .zero, .blank, .left, .left⟩,
  ⟨1, .zero, .one, .left, .right⟩,
  ⟨0, .zero, .one, .stay, .stay⟩,
  ⟨4, .one, .zero, .left, .stay⟩,
  ⟨1, .blank, .one, .stay, .right⟩,
  ⟨3, .one, .zero, .right, .stay⟩,
  ⟨1, .one, .blank, .stay, .right⟩,
  ⟨5, .one, .zero, .stay, .left⟩,
  ⟨0, .blank, .zero, .right, .right⟩,
  ⟨5, .zero, .zero, .right, .left⟩,
  ⟨3, .one, .blank, .left, .left⟩,
  ⟨5, .one, .one, .left, .left⟩,
  ⟨2, .zero, .zero, .stay, .right⟩,
  ⟨5, .zero, .blank, .right, .left⟩,
  ⟨0, .one, .blank, .right, .stay⟩,
  ⟨5, .blank, .zero, .right, .stay⟩,
  ⟨4, .zero, .one, .left, .right⟩,
  ⟨2, .blank, .one, .right, .right⟩,
  ⟨0, .zero, .blank, .left, .stay⟩,
  ⟨1, .one, .blank, .stay, .stay⟩,
  ⟨0, .blank, .one, .stay, .left⟩,
  ⟨1, .blank, .zero, .stay, .right⟩,
  ⟨5, .one, .zero, .right, .left⟩,
  ⟨1, .blank, .blank, .stay, .right⟩,
  ⟨5, .zero, .one, .left, .right⟩,
  ⟨0, .zero, .blank, .left, .right⟩,
  ⟨0, .one, .blank, .left, .stay⟩,
  ⟨3, .one, .zero, .left, .right⟩,
  ⟨0, .one, .blank, .right, .left⟩,
  ⟨5, .zero, .zero, .left, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
