import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨3, .blank, .blank, .stay, .left⟩,
  ⟨1, .one, .one, .left, .stay⟩,
  ⟨1, .blank, .zero, .stay, .right⟩,
  ⟨0, .blank, .blank, .left, .stay⟩,
  ⟨5, .zero, .blank, .right, .left⟩,
  ⟨0, .blank, .one, .right, .right⟩,
  ⟨4, .zero, .one, .right, .left⟩,
  ⟨4, .blank, .blank, .right, .stay⟩,
  ⟨3, .zero, .zero, .left, .stay⟩,
  ⟨4, .zero, .zero, .right, .right⟩,
  ⟨5, .zero, .blank, .right, .stay⟩,
  ⟨0, .zero, .one, .stay, .left⟩,
  ⟨2, .blank, .blank, .right, .stay⟩,
  ⟨0, .blank, .blank, .left, .right⟩,
  ⟨1, .zero, .zero, .stay, .stay⟩,
  ⟨3, .one, .blank, .right, .left⟩,
  ⟨5, .one, .zero, .left, .right⟩,
  ⟨5, .blank, .one, .left, .stay⟩,
  ⟨5, .zero, .one, .stay, .right⟩,
  ⟨3, .zero, .zero, .stay, .stay⟩,
  ⟨5, .one, .blank, .stay, .right⟩,
  ⟨0, .blank, .one, .left, .left⟩,
  ⟨5, .one, .blank, .left, .right⟩,
  ⟨3, .blank, .one, .stay, .right⟩,
  ⟨0, .blank, .zero, .left, .left⟩,
  ⟨1, .blank, .one, .stay, .right⟩,
  ⟨3, .blank, .one, .stay, .right⟩,
  ⟨1, .zero, .one, .stay, .right⟩,
  ⟨0, .one, .one, .stay, .left⟩,
  ⟨2, .zero, .blank, .stay, .left⟩,
  ⟨4, .zero, .blank, .left, .left⟩,
  ⟨1, .one, .blank, .right, .left⟩,
  ⟨4, .one, .zero, .left, .stay⟩,
  ⟨2, .zero, .zero, .stay, .stay⟩,
  ⟨3, .blank, .blank, .stay, .stay⟩,
  ⟨5, .blank, .zero, .stay, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
