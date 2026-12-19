import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨3, .blank, .blank, .stay, .left⟩,
  ⟨0, .one, .one, .stay, .stay⟩,
  ⟨0, .zero, .zero, .left, .right⟩,
  ⟨3, .one, .zero, .left, .stay⟩,
  ⟨4, .blank, .zero, .left, .left⟩,
  ⟨0, .one, .blank, .right, .left⟩,
  ⟨1, .zero, .blank, .stay, .stay⟩,
  ⟨4, .blank, .one, .left, .left⟩,
  ⟨4, .zero, .blank, .left, .left⟩,
  ⟨2, .zero, .zero, .right, .left⟩,
  ⟨4, .one, .blank, .left, .right⟩,
  ⟨2, .blank, .zero, .left, .right⟩,
  ⟨2, .one, .zero, .left, .stay⟩,
  ⟨1, .blank, .zero, .right, .left⟩,
  ⟨1, .blank, .blank, .left, .right⟩,
  ⟨2, .blank, .one, .left, .stay⟩,
  ⟨3, .one, .zero, .left, .right⟩,
  ⟨0, .one, .one, .right, .stay⟩,
  ⟨0, .blank, .one, .stay, .right⟩,
  ⟨0, .one, .blank, .left, .stay⟩,
  ⟨3, .one, .zero, .right, .right⟩,
  ⟨4, .one, .zero, .right, .right⟩,
  ⟨1, .blank, .blank, .left, .right⟩,
  ⟨2, .one, .zero, .left, .right⟩,
  ⟨1, .blank, .zero, .stay, .left⟩,
  ⟨0, .blank, .one, .right, .left⟩,
  ⟨3, .zero, .one, .right, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
