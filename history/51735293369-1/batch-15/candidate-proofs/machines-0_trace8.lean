import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨2, .zero, .blank, .stay, .left⟩,
  ⟨1, .zero, .blank, .left, .right⟩,
  ⟨2, .one, .zero, .stay, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨1, .one, .one, .right, .stay⟩,
  ⟨0, .zero, .one, .right, .stay⟩,
  ⟨3, .one, .blank, .stay, .right⟩,
  ⟨0, .zero, .blank, .left, .left⟩,
  ⟨1, .blank, .one, .stay, .left⟩,
  ⟨0, .one, .blank, .stay, .stay⟩,
  ⟨0, .blank, .zero, .left, .right⟩,
  ⟨3, .one, .blank, .left, .right⟩,
  ⟨4, .one, .blank, .stay, .right⟩,
  ⟨3, .blank, .one, .right, .left⟩,
  ⟨3, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .blank, .stay, .left⟩,
  ⟨3, .blank, .blank, .left, .stay⟩,
  ⟨2, .blank, .zero, .left, .left⟩,
  ⟨2, .blank, .one, .stay, .stay⟩,
  ⟨1, .one, .zero, .left, .left⟩,
  ⟨1, .one, .zero, .right, .stay⟩,
  ⟨0, .zero, .zero, .left, .stay⟩,
  ⟨3, .zero, .one, .right, .stay⟩,
  ⟨2, .zero, .blank, .left, .right⟩,
  ⟨2, .one, .one, .stay, .right⟩,
  ⟨4, .one, .one, .stay, .stay⟩,
  ⟨3, .blank, .blank, .left, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
