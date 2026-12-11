import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨3, .blank, .one, .right, .right⟩,
  ⟨2, .one, .blank, .right, .left⟩,
  ⟨2, .one, .zero, .right, .right⟩,
  ⟨2, .blank, .zero, .left, .right⟩,
  ⟨4, .zero, .zero, .left, .right⟩,
  ⟨0, .zero, .blank, .left, .right⟩,
  ⟨4, .zero, .one, .right, .stay⟩,
  ⟨4, .one, .zero, .right, .right⟩,
  ⟨2, .blank, .one, .right, .right⟩,
  ⟨2, .one, .zero, .left, .stay⟩,
  ⟨2, .one, .one, .stay, .left⟩,
  ⟨4, .blank, .one, .left, .right⟩,
  ⟨4, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .right⟩,
  ⟨0, .zero, .one, .stay, .right⟩,
  ⟨1, .blank, .blank, .left, .right⟩,
  ⟨4, .blank, .one, .stay, .left⟩,
  ⟨3, .zero, .blank, .right, .right⟩,
  ⟨2, .zero, .zero, .left, .stay⟩,
  ⟨0, .blank, .zero, .right, .stay⟩,
  ⟨2, .blank, .zero, .right, .right⟩,
  ⟨3, .blank, .zero, .right, .stay⟩,
  ⟨1, .zero, .zero, .stay, .stay⟩,
  ⟨2, .blank, .one, .stay, .left⟩,
  ⟨3, .zero, .blank, .right, .right⟩,
  ⟨0, .blank, .blank, .right, .right⟩,
  ⟨1, .one, .blank, .right, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
