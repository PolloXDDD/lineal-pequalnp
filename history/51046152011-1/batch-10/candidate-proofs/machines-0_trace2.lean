import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨1, .zero, .blank, .right, .right⟩,
  ⟨1, .blank, .zero, .left, .right⟩,
  ⟨4, .one, .one, .right, .right⟩,
  ⟨4, .one, .zero, .left, .left⟩,
  ⟨2, .zero, .blank, .right, .stay⟩,
  ⟨0, .zero, .one, .stay, .right⟩,
  ⟨2, .one, .zero, .left, .right⟩,
  ⟨2, .blank, .one, .right, .left⟩,
  ⟨0, .blank, .one, .right, .right⟩,
  ⟨0, .blank, .one, .stay, .stay⟩,
  ⟨3, .zero, .one, .left, .stay⟩,
  ⟨1, .blank, .blank, .left, .stay⟩,
  ⟨1, .zero, .blank, .stay, .left⟩,
  ⟨4, .one, .blank, .stay, .left⟩,
  ⟨1, .zero, .one, .right, .right⟩,
  ⟨4, .blank, .one, .stay, .right⟩,
  ⟨2, .blank, .blank, .stay, .stay⟩,
  ⟨3, .one, .blank, .right, .stay⟩,
  ⟨0, .zero, .blank, .stay, .left⟩,
  ⟨2, .zero, .blank, .left, .left⟩,
  ⟨1, .zero, .one, .stay, .stay⟩,
  ⟨2, .one, .one, .left, .left⟩,
  ⟨2, .blank, .one, .left, .right⟩,
  ⟨2, .blank, .one, .left, .right⟩,
  ⟨3, .blank, .blank, .right, .stay⟩,
  ⟨0, .one, .blank, .stay, .right⟩,
  ⟨0, .blank, .zero, .left, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
