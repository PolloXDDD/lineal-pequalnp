import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨0, .blank, .blank, .right, .right⟩,
  ⟨3, .one, .one, .stay, .left⟩,
  ⟨3, .blank, .zero, .stay, .right⟩,
  ⟨2, .one, .zero, .stay, .left⟩,
  ⟨2, .one, .blank, .right, .left⟩,
  ⟨3, .zero, .zero, .left, .right⟩,
  ⟨1, .blank, .blank, .stay, .stay⟩,
  ⟨1, .one, .one, .right, .left⟩,
  ⟨4, .zero, .zero, .stay, .right⟩,
  ⟨1, .blank, .blank, .left, .right⟩,
  ⟨0, .zero, .blank, .stay, .stay⟩,
  ⟨0, .one, .one, .right, .stay⟩,
  ⟨0, .zero, .one, .left, .left⟩,
  ⟨1, .one, .blank, .stay, .stay⟩,
  ⟨4, .blank, .blank, .left, .stay⟩,
  ⟨3, .one, .one, .right, .left⟩,
  ⟨4, .one, .one, .left, .left⟩,
  ⟨3, .zero, .zero, .left, .left⟩,
  ⟨1, .one, .one, .stay, .left⟩,
  ⟨4, .one, .zero, .stay, .left⟩,
  ⟨1, .zero, .blank, .right, .stay⟩,
  ⟨2, .blank, .blank, .right, .left⟩,
  ⟨3, .blank, .blank, .stay, .left⟩,
  ⟨1, .one, .one, .stay, .left⟩,
  ⟨0, .one, .one, .right, .right⟩,
  ⟨2, .one, .one, .stay, .stay⟩,
  ⟨2, .blank, .one, .right, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
