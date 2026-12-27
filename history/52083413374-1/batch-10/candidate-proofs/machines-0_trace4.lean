import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨0, .blank, .one, .right, .left⟩,
  ⟨2, .one, .blank, .stay, .left⟩,
  ⟨3, .blank, .zero, .left, .left⟩,
  ⟨2, .one, .blank, .stay, .stay⟩,
  ⟨0, .zero, .blank, .stay, .right⟩,
  ⟨3, .one, .blank, .left, .right⟩,
  ⟨3, .blank, .one, .left, .left⟩,
  ⟨3, .zero, .blank, .right, .stay⟩,
  ⟨4, .zero, .zero, .stay, .right⟩,
  ⟨2, .zero, .blank, .stay, .right⟩,
  ⟨4, .zero, .blank, .right, .stay⟩,
  ⟨0, .blank, .one, .left, .left⟩,
  ⟨1, .one, .zero, .left, .right⟩,
  ⟨0, .blank, .blank, .stay, .stay⟩,
  ⟨3, .zero, .blank, .right, .left⟩,
  ⟨3, .zero, .blank, .right, .stay⟩,
  ⟨4, .blank, .blank, .left, .left⟩,
  ⟨4, .blank, .blank, .stay, .right⟩,
  ⟨3, .zero, .blank, .right, .left⟩,
  ⟨2, .zero, .zero, .right, .right⟩,
  ⟨3, .one, .blank, .left, .left⟩,
  ⟨4, .blank, .blank, .left, .right⟩,
  ⟨3, .blank, .blank, .stay, .left⟩,
  ⟨4, .blank, .one, .right, .stay⟩,
  ⟨1, .zero, .blank, .right, .left⟩,
  ⟨1, .blank, .blank, .right, .stay⟩,
  ⟨0, .one, .zero, .stay, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
