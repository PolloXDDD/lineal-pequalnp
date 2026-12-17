import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨0, .blank, .zero, .stay, .right⟩,
  ⟨5, .one, .blank, .stay, .stay⟩,
  ⟨0, .one, .blank, .stay, .stay⟩,
  ⟨4, .zero, .zero, .stay, .stay⟩,
  ⟨0, .zero, .zero, .left, .stay⟩,
  ⟨0, .blank, .one, .left, .left⟩,
  ⟨2, .one, .zero, .right, .stay⟩,
  ⟨5, .blank, .zero, .left, .stay⟩,
  ⟨2, .zero, .one, .left, .right⟩,
  ⟨2, .blank, .one, .left, .stay⟩,
  ⟨3, .one, .blank, .stay, .left⟩,
  ⟨1, .one, .blank, .right, .left⟩,
  ⟨4, .zero, .one, .left, .right⟩,
  ⟨1, .one, .zero, .left, .left⟩,
  ⟨0, .one, .one, .stay, .right⟩,
  ⟨3, .zero, .blank, .stay, .stay⟩,
  ⟨1, .zero, .zero, .right, .stay⟩,
  ⟨1, .blank, .one, .right, .left⟩,
  ⟨2, .zero, .one, .left, .right⟩,
  ⟨4, .one, .zero, .right, .right⟩,
  ⟨5, .zero, .one, .left, .right⟩,
  ⟨5, .blank, .one, .stay, .left⟩,
  ⟨2, .zero, .blank, .right, .left⟩,
  ⟨3, .one, .blank, .right, .stay⟩,
  ⟨1, .one, .one, .right, .right⟩,
  ⟨1, .zero, .one, .left, .left⟩,
  ⟨1, .blank, .one, .right, .left⟩,
  ⟨3, .one, .one, .left, .stay⟩,
  ⟨3, .blank, .one, .left, .stay⟩,
  ⟨4, .zero, .one, .right, .stay⟩,
  ⟨1, .zero, .blank, .right, .right⟩,
  ⟨0, .blank, .blank, .stay, .right⟩,
  ⟨4, .one, .zero, .right, .stay⟩,
  ⟨0, .zero, .blank, .left, .left⟩,
  ⟨1, .blank, .blank, .left, .right⟩,
  ⟨3, .one, .one, .left, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
