import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨2, .one, .zero, .stay, .right⟩,
  ⟨1, .one, .blank, .stay, .left⟩,
  ⟨3, .zero, .zero, .right, .right⟩,
  ⟨0, .one, .zero, .left, .right⟩,
  ⟨3, .blank, .zero, .stay, .left⟩,
  ⟨3, .zero, .blank, .right, .left⟩,
  ⟨4, .zero, .zero, .right, .stay⟩,
  ⟨1, .zero, .zero, .left, .left⟩,
  ⟨4, .one, .one, .right, .stay⟩,
  ⟨0, .zero, .blank, .left, .stay⟩,
  ⟨1, .zero, .one, .stay, .left⟩,
  ⟨4, .zero, .one, .right, .left⟩,
  ⟨2, .blank, .zero, .stay, .left⟩,
  ⟨2, .one, .one, .right, .left⟩,
  ⟨0, .blank, .blank, .right, .left⟩,
  ⟨1, .zero, .blank, .stay, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .blank, .zero, .stay, .left⟩,
  ⟨3, .zero, .zero, .left, .stay⟩,
  ⟨3, .one, .blank, .stay, .right⟩,
  ⟨1, .one, .one, .right, .left⟩,
  ⟨3, .blank, .zero, .left, .left⟩,
  ⟨2, .blank, .blank, .left, .left⟩,
  ⟨4, .zero, .zero, .right, .left⟩,
  ⟨3, .blank, .one, .right, .stay⟩,
  ⟨4, .zero, .one, .left, .stay⟩,
  ⟨3, .blank, .blank, .right, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
