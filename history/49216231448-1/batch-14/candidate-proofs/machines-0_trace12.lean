import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨1, .one, .blank, .left, .right⟩,
  ⟨2, .one, .zero, .right, .right⟩,
  ⟨0, .zero, .zero, .left, .right⟩,
  ⟨4, .blank, .one, .left, .stay⟩,
  ⟨3, .zero, .blank, .stay, .right⟩,
  ⟨4, .zero, .one, .stay, .left⟩,
  ⟨5, .one, .zero, .right, .stay⟩,
  ⟨2, .zero, .zero, .right, .stay⟩,
  ⟨5, .one, .blank, .right, .left⟩,
  ⟨0, .one, .zero, .left, .left⟩,
  ⟨4, .one, .one, .stay, .right⟩,
  ⟨4, .blank, .one, .stay, .right⟩,
  ⟨5, .blank, .one, .left, .right⟩,
  ⟨2, .zero, .blank, .right, .right⟩,
  ⟨3, .one, .one, .left, .right⟩,
  ⟨5, .one, .blank, .left, .right⟩,
  ⟨3, .blank, .zero, .right, .left⟩,
  ⟨2, .one, .blank, .left, .right⟩,
  ⟨1, .blank, .zero, .left, .right⟩,
  ⟨1, .zero, .one, .right, .left⟩,
  ⟨0, .zero, .zero, .stay, .stay⟩,
  ⟨3, .blank, .zero, .right, .right⟩,
  ⟨5, .blank, .zero, .left, .stay⟩,
  ⟨1, .one, .one, .right, .left⟩,
  ⟨5, .one, .one, .right, .right⟩,
  ⟨5, .one, .zero, .stay, .left⟩,
  ⟨5, .blank, .blank, .left, .stay⟩,
  ⟨0, .zero, .one, .stay, .right⟩,
  ⟨2, .zero, .one, .right, .right⟩,
  ⟨0, .blank, .one, .left, .right⟩,
  ⟨4, .one, .one, .right, .right⟩,
  ⟨4, .blank, .zero, .stay, .left⟩,
  ⟨5, .zero, .blank, .right, .left⟩,
  ⟨3, .one, .one, .right, .stay⟩,
  ⟨2, .zero, .zero, .stay, .right⟩,
  ⟨0, .blank, .blank, .right, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
