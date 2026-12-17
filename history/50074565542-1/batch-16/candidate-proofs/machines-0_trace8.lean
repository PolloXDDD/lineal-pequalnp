import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨1, .zero, .one, .stay, .left⟩,
  ⟨5, .one, .zero, .right, .right⟩,
  ⟨4, .one, .one, .right, .stay⟩,
  ⟨0, .one, .blank, .left, .right⟩,
  ⟨4, .zero, .one, .right, .left⟩,
  ⟨5, .blank, .blank, .stay, .stay⟩,
  ⟨2, .zero, .one, .left, .stay⟩,
  ⟨5, .blank, .blank, .stay, .stay⟩,
  ⟨4, .zero, .blank, .left, .stay⟩,
  ⟨1, .blank, .blank, .left, .left⟩,
  ⟨4, .zero, .zero, .left, .right⟩,
  ⟨5, .one, .zero, .left, .right⟩,
  ⟨5, .zero, .zero, .stay, .right⟩,
  ⟨1, .blank, .zero, .left, .right⟩,
  ⟨2, .zero, .one, .stay, .stay⟩,
  ⟨3, .zero, .blank, .left, .stay⟩,
  ⟨2, .zero, .blank, .left, .right⟩,
  ⟨4, .zero, .one, .stay, .left⟩,
  ⟨1, .zero, .zero, .left, .stay⟩,
  ⟨2, .one, .blank, .right, .stay⟩,
  ⟨0, .blank, .blank, .right, .left⟩,
  ⟨5, .blank, .blank, .right, .left⟩,
  ⟨0, .zero, .one, .stay, .left⟩,
  ⟨5, .blank, .one, .stay, .right⟩,
  ⟨0, .blank, .zero, .right, .right⟩,
  ⟨1, .zero, .one, .stay, .right⟩,
  ⟨5, .blank, .zero, .right, .stay⟩,
  ⟨3, .blank, .blank, .left, .stay⟩,
  ⟨3, .blank, .one, .right, .left⟩,
  ⟨3, .zero, .zero, .stay, .right⟩,
  ⟨5, .one, .zero, .left, .right⟩,
  ⟨2, .blank, .zero, .left, .right⟩,
  ⟨3, .one, .zero, .right, .left⟩,
  ⟨1, .blank, .zero, .left, .left⟩,
  ⟨3, .blank, .zero, .stay, .left⟩,
  ⟨0, .zero, .blank, .left, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
