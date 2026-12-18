import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨2, .blank, .zero, .stay, .right⟩,
  ⟨1, .one, .one, .left, .right⟩,
  ⟨0, .zero, .one, .left, .right⟩,
  ⟨2, .blank, .zero, .left, .right⟩,
  ⟨0, .blank, .blank, .right, .right⟩,
  ⟨0, .blank, .zero, .stay, .left⟩,
  ⟨2, .blank, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .stay, .right⟩,
  ⟨4, .zero, .zero, .stay, .right⟩,
  ⟨2, .blank, .one, .stay, .right⟩,
  ⟨3, .zero, .zero, .left, .left⟩,
  ⟨0, .blank, .blank, .right, .right⟩,
  ⟨3, .zero, .zero, .stay, .stay⟩,
  ⟨2, .zero, .one, .right, .stay⟩,
  ⟨1, .zero, .one, .right, .right⟩,
  ⟨2, .zero, .blank, .stay, .left⟩,
  ⟨2, .zero, .blank, .right, .right⟩,
  ⟨2, .zero, .one, .right, .left⟩,
  ⟨1, .one, .blank, .left, .stay⟩,
  ⟨0, .zero, .one, .stay, .stay⟩,
  ⟨2, .blank, .zero, .stay, .right⟩,
  ⟨3, .one, .one, .right, .stay⟩,
  ⟨3, .blank, .blank, .stay, .stay⟩,
  ⟨2, .zero, .one, .right, .left⟩,
  ⟨3, .one, .blank, .right, .stay⟩,
  ⟨2, .one, .one, .left, .stay⟩,
  ⟨3, .one, .blank, .right, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
