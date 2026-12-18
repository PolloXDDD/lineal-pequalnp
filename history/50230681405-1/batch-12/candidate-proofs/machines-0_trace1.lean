import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨0, .one, .zero, .left, .left⟩,
  ⟨1, .one, .one, .left, .right⟩,
  ⟨2, .zero, .blank, .right, .stay⟩,
  ⟨3, .blank, .zero, .left, .stay⟩,
  ⟨4, .zero, .zero, .stay, .left⟩,
  ⟨0, .blank, .one, .left, .stay⟩,
  ⟨4, .one, .zero, .stay, .left⟩,
  ⟨3, .blank, .blank, .left, .left⟩,
  ⟨3, .blank, .one, .stay, .stay⟩,
  ⟨3, .zero, .blank, .stay, .left⟩,
  ⟨2, .one, .blank, .stay, .right⟩,
  ⟨3, .zero, .one, .left, .right⟩,
  ⟨4, .one, .one, .right, .left⟩,
  ⟨3, .zero, .zero, .left, .left⟩,
  ⟨3, .zero, .blank, .left, .left⟩,
  ⟨3, .blank, .zero, .left, .stay⟩,
  ⟨2, .one, .zero, .left, .left⟩,
  ⟨4, .zero, .one, .right, .stay⟩,
  ⟨2, .zero, .blank, .stay, .stay⟩,
  ⟨1, .blank, .zero, .right, .stay⟩,
  ⟨2, .zero, .zero, .stay, .right⟩,
  ⟨0, .blank, .zero, .left, .left⟩,
  ⟨2, .zero, .one, .right, .left⟩,
  ⟨0, .blank, .zero, .left, .left⟩,
  ⟨2, .zero, .zero, .left, .left⟩,
  ⟨3, .blank, .blank, .left, .right⟩,
  ⟨2, .zero, .zero, .right, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
