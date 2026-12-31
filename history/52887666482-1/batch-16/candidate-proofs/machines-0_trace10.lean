import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨2, .one, .blank, .stay, .left⟩,
  ⟨0, .zero, .blank, .stay, .stay⟩,
  ⟨2, .one, .blank, .stay, .left⟩,
  ⟨2, .zero, .zero, .right, .right⟩,
  ⟨2, .zero, .blank, .stay, .right⟩,
  ⟨0, .blank, .one, .right, .left⟩,
  ⟨3, .blank, .blank, .left, .stay⟩,
  ⟨1, .zero, .one, .right, .right⟩,
  ⟨4, .one, .one, .left, .right⟩,
  ⟨3, .blank, .one, .left, .right⟩,
  ⟨1, .blank, .zero, .left, .stay⟩,
  ⟨3, .zero, .zero, .stay, .right⟩,
  ⟨3, .blank, .blank, .stay, .stay⟩,
  ⟨1, .blank, .zero, .left, .right⟩,
  ⟨2, .zero, .blank, .left, .right⟩,
  ⟨2, .zero, .zero, .right, .right⟩,
  ⟨4, .one, .zero, .stay, .left⟩,
  ⟨4, .blank, .blank, .left, .right⟩,
  ⟨1, .zero, .blank, .left, .left⟩,
  ⟨0, .one, .zero, .left, .right⟩,
  ⟨3, .one, .one, .stay, .stay⟩,
  ⟨0, .blank, .one, .left, .right⟩,
  ⟨1, .blank, .blank, .stay, .right⟩,
  ⟨0, .blank, .blank, .stay, .left⟩,
  ⟨2, .blank, .zero, .stay, .left⟩,
  ⟨0, .one, .zero, .stay, .left⟩,
  ⟨2, .zero, .zero, .left, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
