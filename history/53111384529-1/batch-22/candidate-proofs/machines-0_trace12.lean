import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨1, .zero, .zero, .stay, .left⟩,
  ⟨0, .one, .blank, .stay, .left⟩,
  ⟨4, .blank, .blank, .right, .left⟩,
  ⟨2, .zero, .one, .left, .right⟩,
  ⟨0, .zero, .one, .stay, .right⟩,
  ⟨2, .blank, .blank, .left, .left⟩,
  ⟨2, .zero, .blank, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .stay⟩,
  ⟨3, .one, .blank, .stay, .stay⟩,
  ⟨2, .zero, .zero, .stay, .stay⟩,
  ⟨0, .zero, .one, .stay, .right⟩,
  ⟨4, .one, .one, .left, .stay⟩,
  ⟨5, .zero, .zero, .right, .stay⟩,
  ⟨3, .zero, .blank, .left, .left⟩,
  ⟨3, .zero, .blank, .left, .right⟩,
  ⟨1, .one, .blank, .right, .left⟩,
  ⟨3, .blank, .one, .right, .right⟩,
  ⟨5, .one, .zero, .stay, .right⟩,
  ⟨0, .zero, .blank, .left, .right⟩,
  ⟨4, .one, .blank, .stay, .right⟩,
  ⟨3, .one, .one, .stay, .right⟩,
  ⟨0, .zero, .zero, .left, .stay⟩,
  ⟨0, .zero, .zero, .stay, .stay⟩,
  ⟨2, .one, .zero, .left, .right⟩,
  ⟨1, .blank, .one, .right, .stay⟩,
  ⟨0, .zero, .blank, .left, .right⟩,
  ⟨2, .blank, .one, .right, .left⟩,
  ⟨5, .zero, .zero, .right, .left⟩,
  ⟨3, .one, .blank, .stay, .right⟩,
  ⟨0, .one, .one, .right, .right⟩,
  ⟨1, .zero, .blank, .left, .left⟩,
  ⟨1, .zero, .blank, .left, .left⟩,
  ⟨0, .blank, .blank, .left, .left⟩,
  ⟨3, .one, .one, .left, .left⟩,
  ⟨2, .blank, .zero, .stay, .right⟩,
  ⟨3, .one, .one, .stay, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
