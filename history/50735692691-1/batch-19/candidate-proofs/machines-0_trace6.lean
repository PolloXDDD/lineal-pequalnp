import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨1, .one, .zero, .right, .left⟩,
  ⟨5, .blank, .zero, .left, .right⟩,
  ⟨3, .blank, .one, .left, .stay⟩,
  ⟨1, .one, .zero, .left, .right⟩,
  ⟨0, .blank, .blank, .right, .left⟩,
  ⟨3, .zero, .one, .stay, .right⟩,
  ⟨2, .blank, .zero, .left, .left⟩,
  ⟨3, .zero, .blank, .left, .stay⟩,
  ⟨2, .one, .one, .right, .right⟩,
  ⟨2, .zero, .one, .right, .stay⟩,
  ⟨3, .one, .zero, .stay, .left⟩,
  ⟨0, .one, .blank, .right, .stay⟩,
  ⟨4, .one, .zero, .stay, .right⟩,
  ⟨3, .one, .blank, .stay, .stay⟩,
  ⟨4, .blank, .zero, .left, .right⟩,
  ⟨3, .zero, .blank, .stay, .left⟩,
  ⟨1, .one, .one, .stay, .right⟩,
  ⟨1, .one, .blank, .right, .left⟩,
  ⟨3, .blank, .one, .right, .left⟩,
  ⟨4, .blank, .one, .right, .stay⟩,
  ⟨5, .one, .one, .right, .stay⟩,
  ⟨4, .blank, .zero, .left, .left⟩,
  ⟨1, .blank, .one, .stay, .right⟩,
  ⟨4, .one, .blank, .stay, .stay⟩,
  ⟨2, .one, .zero, .stay, .right⟩,
  ⟨3, .blank, .blank, .right, .left⟩,
  ⟨2, .zero, .blank, .stay, .left⟩,
  ⟨0, .blank, .blank, .left, .right⟩,
  ⟨1, .blank, .blank, .stay, .right⟩,
  ⟨5, .zero, .one, .right, .left⟩,
  ⟨2, .zero, .one, .right, .stay⟩,
  ⟨0, .blank, .zero, .right, .right⟩,
  ⟨1, .zero, .blank, .left, .stay⟩,
  ⟨0, .blank, .blank, .right, .right⟩,
  ⟨3, .one, .blank, .left, .stay⟩,
  ⟨2, .blank, .one, .stay, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
