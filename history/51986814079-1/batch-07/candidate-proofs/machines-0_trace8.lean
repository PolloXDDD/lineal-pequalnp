import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨0, .zero, .one, .left, .right⟩,
  ⟨1, .zero, .blank, .stay, .right⟩,
  ⟨1, .one, .blank, .left, .left⟩,
  ⟨4, .zero, .blank, .right, .right⟩,
  ⟨5, .one, .one, .left, .right⟩,
  ⟨0, .blank, .one, .stay, .left⟩,
  ⟨1, .one, .blank, .right, .left⟩,
  ⟨1, .blank, .blank, .right, .left⟩,
  ⟨0, .zero, .zero, .left, .stay⟩,
  ⟨5, .zero, .blank, .left, .right⟩,
  ⟨1, .zero, .zero, .left, .right⟩,
  ⟨5, .one, .one, .stay, .stay⟩,
  ⟨5, .zero, .one, .left, .stay⟩,
  ⟨2, .zero, .zero, .stay, .right⟩,
  ⟨2, .one, .blank, .left, .right⟩,
  ⟨3, .blank, .one, .stay, .left⟩,
  ⟨5, .blank, .blank, .stay, .right⟩,
  ⟨2, .blank, .blank, .stay, .left⟩,
  ⟨3, .blank, .zero, .right, .stay⟩,
  ⟨0, .one, .zero, .stay, .left⟩,
  ⟨4, .blank, .blank, .right, .right⟩,
  ⟨1, .blank, .one, .stay, .stay⟩,
  ⟨4, .zero, .blank, .stay, .right⟩,
  ⟨5, .one, .zero, .left, .right⟩,
  ⟨4, .one, .blank, .stay, .left⟩,
  ⟨3, .blank, .one, .right, .right⟩,
  ⟨5, .zero, .one, .right, .stay⟩,
  ⟨5, .zero, .blank, .stay, .left⟩,
  ⟨5, .blank, .zero, .right, .stay⟩,
  ⟨0, .zero, .zero, .left, .right⟩,
  ⟨0, .zero, .zero, .left, .stay⟩,
  ⟨2, .one, .one, .left, .stay⟩,
  ⟨3, .blank, .blank, .right, .stay⟩,
  ⟨5, .zero, .one, .stay, .right⟩,
  ⟨4, .zero, .blank, .stay, .right⟩,
  ⟨1, .zero, .one, .right, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
