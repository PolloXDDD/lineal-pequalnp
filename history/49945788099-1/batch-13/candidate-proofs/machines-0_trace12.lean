import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨2, .blank, .blank, .right, .right⟩,
  ⟨1, .one, .one, .stay, .stay⟩,
  ⟨1, .one, .blank, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .right⟩,
  ⟨3, .blank, .blank, .right, .right⟩,
  ⟨3, .zero, .one, .stay, .left⟩,
  ⟨0, .blank, .blank, .stay, .left⟩,
  ⟨4, .blank, .blank, .left, .right⟩,
  ⟨0, .one, .one, .right, .stay⟩,
  ⟨3, .one, .one, .stay, .stay⟩,
  ⟨4, .blank, .one, .right, .stay⟩,
  ⟨0, .one, .one, .stay, .right⟩,
  ⟨0, .blank, .blank, .stay, .left⟩,
  ⟨2, .blank, .blank, .stay, .right⟩,
  ⟨3, .zero, .one, .stay, .left⟩,
  ⟨2, .blank, .zero, .right, .stay⟩,
  ⟨3, .one, .zero, .left, .stay⟩,
  ⟨3, .zero, .blank, .right, .stay⟩,
  ⟨3, .one, .blank, .stay, .stay⟩,
  ⟨0, .blank, .zero, .right, .left⟩,
  ⟨0, .blank, .blank, .stay, .right⟩,
  ⟨3, .one, .zero, .left, .left⟩,
  ⟨3, .zero, .blank, .stay, .left⟩,
  ⟨2, .blank, .blank, .left, .right⟩,
  ⟨2, .blank, .blank, .right, .stay⟩,
  ⟨1, .blank, .one, .right, .stay⟩,
  ⟨2, .zero, .zero, .stay, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
