import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨2, .zero, .zero, .left, .stay⟩,
  ⟨2, .zero, .blank, .stay, .left⟩,
  ⟨2, .zero, .blank, .right, .stay⟩,
  ⟨4, .one, .blank, .right, .left⟩,
  ⟨2, .blank, .blank, .right, .right⟩,
  ⟨0, .blank, .one, .left, .left⟩,
  ⟨0, .zero, .blank, .left, .right⟩,
  ⟨4, .zero, .zero, .left, .right⟩,
  ⟨4, .zero, .zero, .right, .stay⟩,
  ⟨2, .one, .blank, .left, .stay⟩,
  ⟨1, .zero, .blank, .left, .left⟩,
  ⟨3, .zero, .zero, .left, .right⟩,
  ⟨2, .blank, .blank, .stay, .right⟩,
  ⟨0, .one, .one, .left, .stay⟩,
  ⟨3, .one, .zero, .left, .stay⟩,
  ⟨3, .zero, .one, .left, .left⟩,
  ⟨1, .one, .zero, .left, .left⟩,
  ⟨2, .one, .one, .right, .left⟩,
  ⟨1, .one, .one, .left, .left⟩,
  ⟨0, .zero, .one, .left, .stay⟩,
  ⟨0, .blank, .one, .right, .stay⟩,
  ⟨0, .zero, .blank, .left, .stay⟩,
  ⟨0, .zero, .blank, .left, .stay⟩,
  ⟨0, .zero, .blank, .left, .stay⟩,
  ⟨4, .blank, .zero, .stay, .left⟩,
  ⟨0, .one, .zero, .left, .stay⟩,
  ⟨0, .one, .zero, .stay, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
