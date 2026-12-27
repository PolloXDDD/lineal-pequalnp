import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨3, .blank, .zero, .stay, .stay⟩,
  ⟨3, .one, .one, .stay, .stay⟩,
  ⟨1, .one, .blank, .right, .right⟩,
  ⟨4, .one, .zero, .right, .left⟩,
  ⟨2, .one, .blank, .stay, .left⟩,
  ⟨0, .blank, .zero, .left, .left⟩,
  ⟨1, .one, .one, .right, .right⟩,
  ⟨4, .blank, .one, .left, .stay⟩,
  ⟨4, .one, .one, .right, .right⟩,
  ⟨0, .one, .zero, .right, .left⟩,
  ⟨0, .blank, .zero, .stay, .stay⟩,
  ⟨5, .one, .one, .left, .right⟩,
  ⟨1, .blank, .one, .stay, .left⟩,
  ⟨2, .one, .one, .stay, .left⟩,
  ⟨3, .one, .blank, .stay, .stay⟩,
  ⟨2, .blank, .blank, .right, .right⟩,
  ⟨3, .one, .blank, .right, .right⟩,
  ⟨2, .one, .blank, .stay, .left⟩,
  ⟨3, .blank, .one, .stay, .left⟩,
  ⟨3, .zero, .one, .right, .left⟩,
  ⟨0, .zero, .one, .right, .right⟩,
  ⟨0, .blank, .blank, .left, .right⟩,
  ⟨2, .one, .one, .right, .stay⟩,
  ⟨1, .blank, .blank, .stay, .right⟩,
  ⟨1, .blank, .zero, .left, .right⟩,
  ⟨1, .blank, .one, .stay, .left⟩,
  ⟨2, .zero, .zero, .stay, .stay⟩,
  ⟨3, .one, .zero, .left, .left⟩,
  ⟨2, .blank, .one, .stay, .left⟩,
  ⟨3, .blank, .blank, .left, .right⟩,
  ⟨0, .zero, .one, .left, .left⟩,
  ⟨5, .blank, .zero, .left, .left⟩,
  ⟨4, .blank, .zero, .left, .stay⟩,
  ⟨1, .one, .zero, .right, .stay⟩,
  ⟨0, .one, .one, .left, .right⟩,
  ⟨5, .blank, .one, .left, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
