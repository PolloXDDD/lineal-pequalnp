import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨3, .blank, .blank, .stay, .right⟩,
  ⟨1, .one, .zero, .left, .left⟩,
  ⟨2, .one, .blank, .right, .right⟩,
  ⟨2, .one, .one, .stay, .left⟩,
  ⟨2, .blank, .one, .stay, .stay⟩,
  ⟨2, .one, .zero, .left, .stay⟩,
  ⟨4, .zero, .blank, .right, .stay⟩,
  ⟨4, .one, .zero, .stay, .left⟩,
  ⟨0, .one, .blank, .left, .left⟩,
  ⟨4, .zero, .zero, .left, .stay⟩,
  ⟨0, .zero, .zero, .stay, .left⟩,
  ⟨1, .one, .zero, .left, .left⟩,
  ⟨4, .one, .zero, .right, .left⟩,
  ⟨3, .blank, .zero, .right, .left⟩,
  ⟨1, .blank, .zero, .right, .right⟩,
  ⟨0, .zero, .blank, .right, .right⟩,
  ⟨0, .zero, .one, .left, .stay⟩,
  ⟨3, .blank, .blank, .stay, .left⟩,
  ⟨1, .blank, .blank, .left, .left⟩,
  ⟨1, .blank, .one, .left, .left⟩,
  ⟨2, .zero, .one, .right, .right⟩,
  ⟨3, .zero, .one, .left, .stay⟩,
  ⟨3, .blank, .blank, .stay, .stay⟩,
  ⟨3, .blank, .zero, .stay, .stay⟩,
  ⟨3, .zero, .blank, .left, .left⟩,
  ⟨1, .zero, .one, .right, .stay⟩,
  ⟨0, .one, .one, .stay, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
