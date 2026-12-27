import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨0, .zero, .zero, .stay, .stay⟩,
  ⟨1, .blank, .one, .right, .left⟩,
  ⟨3, .blank, .one, .right, .left⟩,
  ⟨2, .blank, .one, .left, .right⟩,
  ⟨3, .blank, .one, .left, .stay⟩,
  ⟨0, .one, .zero, .right, .left⟩,
  ⟨0, .one, .blank, .left, .right⟩,
  ⟨4, .blank, .zero, .left, .right⟩,
  ⟨0, .one, .blank, .right, .stay⟩,
  ⟨1, .one, .one, .stay, .right⟩,
  ⟨0, .blank, .one, .stay, .left⟩,
  ⟨2, .one, .zero, .left, .left⟩,
  ⟨1, .one, .one, .left, .left⟩,
  ⟨0, .blank, .blank, .left, .stay⟩,
  ⟨4, .blank, .zero, .right, .right⟩,
  ⟨2, .zero, .blank, .left, .left⟩,
  ⟨3, .zero, .blank, .right, .left⟩,
  ⟨4, .blank, .zero, .right, .left⟩,
  ⟨4, .one, .blank, .left, .stay⟩,
  ⟨4, .zero, .blank, .left, .left⟩,
  ⟨3, .blank, .one, .left, .left⟩,
  ⟨3, .one, .blank, .left, .left⟩,
  ⟨1, .blank, .blank, .stay, .left⟩,
  ⟨2, .one, .zero, .left, .stay⟩,
  ⟨1, .blank, .one, .stay, .stay⟩,
  ⟨1, .blank, .one, .right, .left⟩,
  ⟨2, .one, .one, .left, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
