import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨0, .blank, .one, .left, .right⟩,
  ⟨1, .blank, .blank, .right, .left⟩,
  ⟨0, .one, .one, .stay, .stay⟩,
  ⟨3, .zero, .zero, .stay, .left⟩,
  ⟨2, .zero, .zero, .left, .right⟩,
  ⟨2, .zero, .zero, .left, .stay⟩,
  ⟨2, .blank, .zero, .stay, .right⟩,
  ⟨5, .one, .blank, .stay, .right⟩,
  ⟨0, .one, .one, .left, .left⟩,
  ⟨1, .blank, .zero, .left, .right⟩,
  ⟨1, .one, .blank, .right, .stay⟩,
  ⟨5, .one, .one, .right, .left⟩,
  ⟨4, .one, .zero, .right, .left⟩,
  ⟨1, .one, .one, .left, .stay⟩,
  ⟨0, .one, .zero, .left, .left⟩,
  ⟨2, .one, .one, .left, .right⟩,
  ⟨3, .blank, .zero, .right, .left⟩,
  ⟨2, .zero, .one, .left, .right⟩,
  ⟨1, .one, .one, .stay, .right⟩,
  ⟨3, .zero, .one, .left, .stay⟩,
  ⟨5, .zero, .blank, .stay, .right⟩,
  ⟨5, .zero, .zero, .right, .right⟩,
  ⟨4, .blank, .zero, .stay, .stay⟩,
  ⟨5, .one, .zero, .stay, .stay⟩,
  ⟨4, .zero, .zero, .left, .right⟩,
  ⟨5, .zero, .zero, .stay, .right⟩,
  ⟨1, .blank, .blank, .right, .right⟩,
  ⟨3, .one, .blank, .left, .right⟩,
  ⟨5, .zero, .zero, .stay, .right⟩,
  ⟨0, .zero, .blank, .stay, .stay⟩,
  ⟨2, .blank, .one, .right, .left⟩,
  ⟨0, .blank, .zero, .left, .left⟩,
  ⟨2, .blank, .blank, .right, .stay⟩,
  ⟨3, .one, .zero, .stay, .left⟩,
  ⟨0, .zero, .blank, .left, .stay⟩,
  ⟨0, .one, .zero, .left, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
