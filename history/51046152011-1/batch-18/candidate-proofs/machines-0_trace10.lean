import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨1, .blank, .one, .right, .right⟩,
  ⟨2, .one, .one, .stay, .left⟩,
  ⟨0, .zero, .zero, .right, .right⟩,
  ⟨0, .blank, .one, .left, .right⟩,
  ⟨0, .one, .blank, .stay, .right⟩,
  ⟨2, .zero, .one, .stay, .left⟩,
  ⟨2, .blank, .one, .stay, .left⟩,
  ⟨0, .one, .one, .stay, .left⟩,
  ⟨3, .zero, .blank, .left, .right⟩,
  ⟨2, .zero, .zero, .stay, .stay⟩,
  ⟨0, .blank, .blank, .left, .right⟩,
  ⟨3, .blank, .blank, .left, .left⟩,
  ⟨1, .one, .one, .right, .right⟩,
  ⟨4, .zero, .zero, .stay, .right⟩,
  ⟨3, .one, .zero, .right, .stay⟩,
  ⟨2, .one, .zero, .stay, .right⟩,
  ⟨2, .one, .blank, .right, .right⟩,
  ⟨3, .blank, .one, .right, .left⟩,
  ⟨5, .zero, .zero, .stay, .left⟩,
  ⟨5, .one, .zero, .right, .left⟩,
  ⟨0, .one, .blank, .left, .stay⟩,
  ⟨0, .blank, .zero, .left, .right⟩,
  ⟨1, .one, .one, .right, .left⟩,
  ⟨4, .blank, .one, .stay, .right⟩,
  ⟨3, .zero, .zero, .stay, .right⟩,
  ⟨3, .zero, .blank, .stay, .stay⟩,
  ⟨4, .blank, .blank, .stay, .left⟩,
  ⟨0, .one, .blank, .stay, .right⟩,
  ⟨2, .zero, .zero, .stay, .stay⟩,
  ⟨1, .one, .zero, .left, .right⟩,
  ⟨2, .one, .zero, .left, .right⟩,
  ⟨2, .zero, .blank, .left, .stay⟩,
  ⟨0, .one, .zero, .left, .right⟩,
  ⟨1, .zero, .one, .stay, .stay⟩,
  ⟨5, .one, .zero, .stay, .right⟩,
  ⟨5, .zero, .blank, .left, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
