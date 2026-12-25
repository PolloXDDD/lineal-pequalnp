import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨0, .zero, .one, .right, .stay⟩,
  ⟨3, .one, .one, .left, .stay⟩,
  ⟨3, .blank, .one, .stay, .right⟩,
  ⟨4, .blank, .one, .right, .stay⟩,
  ⟨3, .one, .one, .left, .stay⟩,
  ⟨2, .blank, .blank, .right, .right⟩,
  ⟨3, .one, .blank, .right, .right⟩,
  ⟨0, .zero, .blank, .left, .right⟩,
  ⟨2, .zero, .blank, .stay, .right⟩,
  ⟨0, .one, .zero, .left, .left⟩,
  ⟨3, .blank, .zero, .stay, .right⟩,
  ⟨3, .blank, .blank, .stay, .right⟩,
  ⟨4, .zero, .blank, .left, .stay⟩,
  ⟨3, .zero, .zero, .right, .right⟩,
  ⟨0, .blank, .zero, .stay, .right⟩,
  ⟨2, .zero, .one, .left, .left⟩,
  ⟨2, .blank, .one, .stay, .left⟩,
  ⟨0, .one, .one, .right, .right⟩,
  ⟨2, .zero, .blank, .right, .stay⟩,
  ⟨1, .one, .blank, .left, .stay⟩,
  ⟨0, .blank, .blank, .stay, .left⟩,
  ⟨2, .one, .blank, .stay, .left⟩,
  ⟨0, .one, .blank, .left, .right⟩,
  ⟨1, .zero, .one, .left, .left⟩,
  ⟨0, .blank, .zero, .left, .right⟩,
  ⟨4, .blank, .one, .left, .left⟩,
  ⟨2, .zero, .blank, .stay, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
