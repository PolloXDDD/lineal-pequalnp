import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨5, .blank, .blank, .left, .stay⟩,
  ⟨3, .blank, .one, .stay, .stay⟩,
  ⟨1, .zero, .blank, .right, .stay⟩,
  ⟨1, .one, .blank, .left, .stay⟩,
  ⟨3, .blank, .blank, .right, .left⟩,
  ⟨0, .blank, .blank, .left, .stay⟩,
  ⟨4, .one, .zero, .right, .left⟩,
  ⟨1, .one, .blank, .stay, .stay⟩,
  ⟨3, .blank, .one, .left, .left⟩,
  ⟨0, .zero, .one, .stay, .left⟩,
  ⟨0, .blank, .zero, .left, .stay⟩,
  ⟨1, .blank, .one, .stay, .right⟩,
  ⟨0, .blank, .zero, .right, .stay⟩,
  ⟨0, .zero, .one, .stay, .right⟩,
  ⟨5, .zero, .one, .left, .stay⟩,
  ⟨3, .zero, .blank, .right, .left⟩,
  ⟨0, .zero, .zero, .left, .stay⟩,
  ⟨1, .zero, .blank, .stay, .stay⟩,
  ⟨3, .one, .zero, .left, .right⟩,
  ⟨2, .zero, .one, .stay, .left⟩,
  ⟨2, .zero, .zero, .left, .right⟩,
  ⟨1, .blank, .one, .left, .right⟩,
  ⟨1, .one, .one, .left, .stay⟩,
  ⟨5, .blank, .one, .right, .stay⟩,
  ⟨2, .zero, .blank, .right, .right⟩,
  ⟨2, .zero, .one, .left, .stay⟩,
  ⟨0, .one, .zero, .left, .stay⟩,
  ⟨1, .blank, .zero, .right, .left⟩,
  ⟨3, .blank, .zero, .stay, .right⟩,
  ⟨4, .one, .zero, .right, .right⟩,
  ⟨2, .zero, .blank, .stay, .left⟩,
  ⟨2, .blank, .zero, .left, .right⟩,
  ⟨4, .blank, .one, .right, .stay⟩,
  ⟨4, .zero, .zero, .stay, .right⟩,
  ⟨3, .one, .blank, .right, .stay⟩,
  ⟨4, .blank, .one, .left, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
