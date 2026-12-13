import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨2, .zero, .blank, .right, .left⟩,
  ⟨0, .one, .blank, .stay, .left⟩,
  ⟨4, .zero, .blank, .left, .left⟩,
  ⟨2, .blank, .blank, .stay, .right⟩,
  ⟨1, .blank, .one, .right, .right⟩,
  ⟨0, .one, .one, .stay, .right⟩,
  ⟨1, .zero, .one, .stay, .left⟩,
  ⟨2, .one, .zero, .stay, .left⟩,
  ⟨1, .blank, .one, .stay, .stay⟩,
  ⟨1, .zero, .one, .right, .stay⟩,
  ⟨2, .blank, .blank, .right, .left⟩,
  ⟨3, .one, .blank, .stay, .left⟩,
  ⟨3, .blank, .blank, .left, .stay⟩,
  ⟨3, .blank, .blank, .stay, .right⟩,
  ⟨2, .one, .blank, .right, .stay⟩,
  ⟨2, .zero, .zero, .stay, .right⟩,
  ⟨3, .zero, .blank, .left, .stay⟩,
  ⟨1, .blank, .one, .right, .stay⟩,
  ⟨0, .one, .blank, .stay, .right⟩,
  ⟨1, .blank, .blank, .right, .stay⟩,
  ⟨1, .blank, .blank, .stay, .left⟩,
  ⟨0, .one, .zero, .right, .stay⟩,
  ⟨2, .blank, .blank, .right, .right⟩,
  ⟨4, .blank, .one, .stay, .stay⟩,
  ⟨1, .blank, .blank, .right, .left⟩,
  ⟨4, .one, .blank, .right, .left⟩,
  ⟨2, .blank, .one, .left, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
