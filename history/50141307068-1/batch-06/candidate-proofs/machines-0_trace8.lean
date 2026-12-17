import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨0, .zero, .one, .left, .stay⟩,
  ⟨0, .blank, .zero, .right, .right⟩,
  ⟨3, .blank, .zero, .right, .stay⟩,
  ⟨1, .one, .one, .stay, .right⟩,
  ⟨1, .zero, .blank, .left, .stay⟩,
  ⟨0, .blank, .blank, .stay, .right⟩,
  ⟨2, .blank, .zero, .left, .stay⟩,
  ⟨4, .zero, .zero, .left, .stay⟩,
  ⟨3, .zero, .one, .left, .stay⟩,
  ⟨1, .blank, .one, .right, .stay⟩,
  ⟨4, .one, .zero, .left, .left⟩,
  ⟨1, .zero, .zero, .right, .stay⟩,
  ⟨0, .one, .one, .left, .right⟩,
  ⟨3, .blank, .zero, .right, .right⟩,
  ⟨1, .blank, .blank, .right, .stay⟩,
  ⟨4, .zero, .blank, .stay, .right⟩,
  ⟨2, .one, .zero, .stay, .right⟩,
  ⟨2, .one, .blank, .right, .left⟩,
  ⟨3, .zero, .zero, .stay, .right⟩,
  ⟨3, .blank, .zero, .left, .right⟩,
  ⟨4, .blank, .blank, .stay, .stay⟩,
  ⟨0, .blank, .zero, .left, .left⟩,
  ⟨1, .zero, .zero, .right, .stay⟩,
  ⟨4, .zero, .zero, .left, .right⟩,
  ⟨2, .blank, .blank, .left, .left⟩,
  ⟨2, .blank, .blank, .left, .left⟩,
  ⟨1, .blank, .blank, .right, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
