import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨1, .one, .one, .stay, .left⟩,
  ⟨4, .one, .one, .left, .stay⟩,
  ⟨5, .zero, .zero, .stay, .left⟩,
  ⟨5, .zero, .blank, .left, .right⟩,
  ⟨0, .zero, .blank, .stay, .right⟩,
  ⟨2, .one, .zero, .right, .stay⟩,
  ⟨0, .blank, .blank, .stay, .left⟩,
  ⟨0, .zero, .one, .right, .right⟩,
  ⟨4, .one, .blank, .left, .right⟩,
  ⟨5, .one, .one, .left, .left⟩,
  ⟨2, .one, .one, .left, .right⟩,
  ⟨4, .zero, .zero, .left, .right⟩,
  ⟨0, .one, .one, .stay, .left⟩,
  ⟨2, .zero, .one, .stay, .right⟩,
  ⟨5, .one, .blank, .right, .right⟩,
  ⟨3, .zero, .blank, .stay, .stay⟩,
  ⟨3, .one, .blank, .right, .left⟩,
  ⟨5, .zero, .blank, .right, .right⟩,
  ⟨1, .blank, .zero, .right, .stay⟩,
  ⟨4, .blank, .one, .left, .right⟩,
  ⟨2, .zero, .one, .left, .right⟩,
  ⟨0, .zero, .blank, .left, .right⟩,
  ⟨2, .one, .blank, .stay, .left⟩,
  ⟨5, .zero, .zero, .stay, .left⟩,
  ⟨3, .blank, .one, .left, .left⟩,
  ⟨5, .blank, .one, .stay, .right⟩,
  ⟨0, .zero, .zero, .stay, .left⟩,
  ⟨5, .zero, .one, .left, .left⟩,
  ⟨0, .zero, .zero, .right, .stay⟩,
  ⟨2, .blank, .one, .left, .right⟩,
  ⟨4, .one, .zero, .left, .right⟩,
  ⟨5, .one, .one, .left, .right⟩,
  ⟨3, .blank, .zero, .left, .right⟩,
  ⟨2, .one, .one, .stay, .right⟩,
  ⟨3, .blank, .zero, .left, .right⟩,
  ⟨5, .blank, .zero, .left, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
