import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨3, .blank, .blank, .stay, .right⟩,
  ⟨1, .zero, .blank, .left, .left⟩,
  ⟨0, .zero, .one, .left, .left⟩,
  ⟨0, .zero, .zero, .right, .stay⟩,
  ⟨2, .blank, .blank, .stay, .stay⟩,
  ⟨0, .zero, .blank, .right, .stay⟩,
  ⟨1, .one, .blank, .right, .right⟩,
  ⟨1, .blank, .zero, .right, .stay⟩,
  ⟨2, .one, .zero, .right, .right⟩,
  ⟨2, .blank, .one, .left, .stay⟩,
  ⟨0, .blank, .blank, .left, .stay⟩,
  ⟨1, .blank, .one, .left, .left⟩,
  ⟨2, .one, .blank, .left, .left⟩,
  ⟨2, .one, .zero, .stay, .stay⟩,
  ⟨4, .zero, .zero, .left, .stay⟩,
  ⟨3, .blank, .one, .left, .stay⟩,
  ⟨2, .one, .blank, .stay, .right⟩,
  ⟨1, .blank, .one, .right, .right⟩,
  ⟨2, .zero, .one, .left, .stay⟩,
  ⟨2, .zero, .zero, .right, .stay⟩,
  ⟨4, .blank, .blank, .right, .right⟩,
  ⟨1, .one, .blank, .stay, .left⟩,
  ⟨2, .zero, .one, .left, .left⟩,
  ⟨1, .zero, .one, .right, .right⟩,
  ⟨3, .one, .blank, .stay, .stay⟩,
  ⟨3, .blank, .one, .right, .stay⟩,
  ⟨2, .one, .blank, .stay, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
