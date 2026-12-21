import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨2, .zero, .one, .stay, .stay⟩,
  ⟨1, .one, .one, .stay, .left⟩,
  ⟨3, .one, .one, .right, .left⟩,
  ⟨0, .one, .one, .left, .left⟩,
  ⟨0, .zero, .blank, .stay, .left⟩,
  ⟨3, .blank, .one, .left, .right⟩,
  ⟨3, .one, .one, .left, .left⟩,
  ⟨3, .one, .zero, .left, .left⟩,
  ⟨2, .blank, .zero, .left, .stay⟩,
  ⟨0, .one, .one, .left, .stay⟩,
  ⟨1, .blank, .zero, .left, .right⟩,
  ⟨1, .blank, .one, .right, .right⟩,
  ⟨0, .blank, .one, .left, .right⟩,
  ⟨0, .zero, .zero, .stay, .stay⟩,
  ⟨0, .one, .blank, .left, .stay⟩,
  ⟨1, .zero, .zero, .stay, .stay⟩,
  ⟨0, .zero, .one, .right, .left⟩,
  ⟨3, .one, .zero, .left, .left⟩,
  ⟨2, .zero, .blank, .stay, .right⟩,
  ⟨4, .zero, .zero, .stay, .left⟩,
  ⟨3, .zero, .blank, .left, .left⟩,
  ⟨0, .zero, .blank, .stay, .stay⟩,
  ⟨2, .zero, .one, .left, .right⟩,
  ⟨2, .one, .one, .stay, .stay⟩,
  ⟨1, .one, .blank, .left, .left⟩,
  ⟨4, .zero, .blank, .stay, .stay⟩,
  ⟨1, .zero, .zero, .left, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
