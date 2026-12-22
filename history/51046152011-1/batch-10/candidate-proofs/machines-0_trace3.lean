import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨3, .zero, .zero, .left, .right⟩,
  ⟨1, .blank, .blank, .right, .right⟩,
  ⟨1, .one, .zero, .right, .stay⟩,
  ⟨4, .blank, .zero, .right, .stay⟩,
  ⟨0, .zero, .one, .stay, .stay⟩,
  ⟨2, .blank, .one, .stay, .right⟩,
  ⟨3, .one, .one, .left, .stay⟩,
  ⟨1, .one, .zero, .right, .stay⟩,
  ⟨2, .one, .blank, .right, .left⟩,
  ⟨1, .one, .one, .stay, .right⟩,
  ⟨2, .zero, .zero, .right, .right⟩,
  ⟨3, .zero, .blank, .right, .left⟩,
  ⟨0, .blank, .one, .right, .left⟩,
  ⟨0, .one, .one, .right, .stay⟩,
  ⟨4, .one, .zero, .stay, .right⟩,
  ⟨2, .one, .blank, .stay, .left⟩,
  ⟨0, .blank, .blank, .right, .right⟩,
  ⟨4, .blank, .zero, .stay, .stay⟩,
  ⟨0, .blank, .blank, .left, .left⟩,
  ⟨4, .zero, .one, .right, .left⟩,
  ⟨1, .zero, .zero, .stay, .right⟩,
  ⟨0, .zero, .blank, .right, .left⟩,
  ⟨2, .blank, .zero, .left, .right⟩,
  ⟨3, .one, .blank, .stay, .stay⟩,
  ⟨3, .blank, .one, .left, .right⟩,
  ⟨2, .blank, .zero, .left, .left⟩,
  ⟨2, .one, .one, .right, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
