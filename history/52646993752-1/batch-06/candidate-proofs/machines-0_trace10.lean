import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨1, .zero, .one, .stay, .left⟩,
  ⟨3, .blank, .one, .left, .right⟩,
  ⟨2, .zero, .one, .left, .left⟩,
  ⟨1, .zero, .blank, .stay, .left⟩,
  ⟨2, .zero, .one, .stay, .left⟩,
  ⟨0, .one, .blank, .right, .right⟩,
  ⟨0, .blank, .one, .right, .left⟩,
  ⟨0, .one, .zero, .stay, .right⟩,
  ⟨3, .zero, .blank, .stay, .right⟩,
  ⟨3, .zero, .one, .left, .right⟩,
  ⟨2, .one, .blank, .right, .left⟩,
  ⟨4, .one, .blank, .stay, .stay⟩,
  ⟨1, .one, .blank, .left, .stay⟩,
  ⟨0, .zero, .zero, .stay, .right⟩,
  ⟨4, .one, .zero, .right, .left⟩,
  ⟨1, .one, .blank, .stay, .right⟩,
  ⟨2, .one, .one, .right, .stay⟩,
  ⟨3, .blank, .one, .stay, .left⟩,
  ⟨1, .zero, .zero, .left, .stay⟩,
  ⟨2, .one, .blank, .right, .stay⟩,
  ⟨2, .blank, .blank, .stay, .stay⟩,
  ⟨0, .blank, .zero, .stay, .left⟩,
  ⟨2, .one, .one, .stay, .stay⟩,
  ⟨4, .blank, .blank, .left, .left⟩,
  ⟨1, .blank, .zero, .right, .stay⟩,
  ⟨3, .zero, .one, .left, .right⟩,
  ⟨1, .one, .blank, .left, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
