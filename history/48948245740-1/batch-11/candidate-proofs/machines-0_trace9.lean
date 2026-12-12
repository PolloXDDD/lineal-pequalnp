import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨4, .blank, .blank, .right, .left⟩,
  ⟨1, .one, .blank, .right, .left⟩,
  ⟨0, .zero, .blank, .stay, .stay⟩,
  ⟨2, .one, .zero, .left, .left⟩,
  ⟨4, .zero, .blank, .right, .right⟩,
  ⟨2, .zero, .one, .right, .left⟩,
  ⟨0, .one, .one, .left, .left⟩,
  ⟨3, .one, .zero, .right, .left⟩,
  ⟨1, .blank, .blank, .stay, .right⟩,
  ⟨1, .blank, .zero, .left, .stay⟩,
  ⟨3, .zero, .zero, .stay, .stay⟩,
  ⟨3, .zero, .blank, .right, .stay⟩,
  ⟨4, .zero, .zero, .right, .left⟩,
  ⟨4, .zero, .one, .right, .stay⟩,
  ⟨2, .one, .one, .right, .right⟩,
  ⟨2, .blank, .zero, .left, .left⟩,
  ⟨0, .blank, .zero, .left, .left⟩,
  ⟨1, .one, .one, .stay, .stay⟩,
  ⟨3, .one, .zero, .stay, .right⟩,
  ⟨2, .zero, .one, .left, .right⟩,
  ⟨4, .blank, .zero, .left, .stay⟩,
  ⟨1, .one, .one, .left, .left⟩,
  ⟨1, .zero, .blank, .left, .right⟩,
  ⟨2, .blank, .one, .right, .stay⟩,
  ⟨3, .blank, .blank, .right, .stay⟩,
  ⟨4, .one, .blank, .left, .left⟩,
  ⟨2, .zero, .one, .right, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
