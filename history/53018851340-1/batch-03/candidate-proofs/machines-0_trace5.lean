import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨1, .one, .one, .right, .stay⟩,
  ⟨0, .one, .zero, .stay, .stay⟩,
  ⟨4, .one, .one, .right, .stay⟩,
  ⟨5, .blank, .blank, .left, .left⟩,
  ⟨0, .blank, .zero, .right, .stay⟩,
  ⟨0, .zero, .blank, .stay, .left⟩,
  ⟨4, .zero, .blank, .stay, .right⟩,
  ⟨1, .one, .blank, .right, .right⟩,
  ⟨5, .blank, .one, .stay, .stay⟩,
  ⟨5, .blank, .blank, .right, .right⟩,
  ⟨3, .one, .one, .left, .right⟩,
  ⟨4, .blank, .one, .stay, .right⟩,
  ⟨0, .blank, .zero, .left, .right⟩,
  ⟨5, .blank, .blank, .stay, .left⟩,
  ⟨0, .zero, .one, .left, .right⟩,
  ⟨3, .zero, .one, .left, .stay⟩,
  ⟨1, .one, .one, .right, .stay⟩,
  ⟨0, .blank, .one, .stay, .right⟩,
  ⟨1, .one, .one, .left, .right⟩,
  ⟨1, .one, .blank, .right, .stay⟩,
  ⟨5, .one, .one, .left, .stay⟩,
  ⟨3, .blank, .one, .stay, .left⟩,
  ⟨0, .one, .one, .left, .left⟩,
  ⟨2, .zero, .one, .right, .left⟩,
  ⟨5, .blank, .zero, .right, .left⟩,
  ⟨1, .zero, .one, .left, .stay⟩,
  ⟨0, .one, .zero, .left, .right⟩,
  ⟨4, .blank, .zero, .stay, .left⟩,
  ⟨2, .blank, .blank, .right, .left⟩,
  ⟨4, .one, .zero, .left, .right⟩,
  ⟨5, .blank, .zero, .stay, .left⟩,
  ⟨2, .blank, .one, .stay, .right⟩,
  ⟨0, .one, .one, .stay, .left⟩,
  ⟨0, .zero, .zero, .stay, .right⟩,
  ⟨5, .one, .blank, .right, .right⟩,
  ⟨2, .one, .blank, .stay, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
