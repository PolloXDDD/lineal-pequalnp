import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨1, .blank, .zero, .left, .right⟩,
  ⟨4, .blank, .one, .left, .stay⟩,
  ⟨1, .zero, .blank, .left, .right⟩,
  ⟨1, .one, .zero, .stay, .stay⟩,
  ⟨4, .blank, .one, .right, .right⟩,
  ⟨0, .blank, .blank, .right, .stay⟩,
  ⟨0, .one, .one, .stay, .stay⟩,
  ⟨2, .blank, .blank, .right, .right⟩,
  ⟨4, .zero, .one, .stay, .left⟩,
  ⟨0, .zero, .one, .left, .left⟩,
  ⟨0, .one, .one, .right, .stay⟩,
  ⟨1, .blank, .zero, .stay, .right⟩,
  ⟨0, .blank, .one, .left, .right⟩,
  ⟨2, .blank, .zero, .stay, .stay⟩,
  ⟨2, .zero, .one, .left, .left⟩,
  ⟨3, .zero, .zero, .right, .left⟩,
  ⟨1, .one, .one, .left, .stay⟩,
  ⟨2, .one, .zero, .left, .left⟩,
  ⟨0, .zero, .one, .right, .stay⟩,
  ⟨0, .blank, .blank, .left, .right⟩,
  ⟨2, .blank, .zero, .left, .right⟩,
  ⟨4, .zero, .zero, .left, .right⟩,
  ⟨4, .blank, .blank, .right, .stay⟩,
  ⟨1, .zero, .blank, .stay, .left⟩,
  ⟨1, .zero, .one, .left, .left⟩,
  ⟨4, .zero, .blank, .right, .right⟩,
  ⟨1, .blank, .zero, .right, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
