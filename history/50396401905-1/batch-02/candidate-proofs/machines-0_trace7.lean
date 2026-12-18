import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨3, .zero, .one, .left, .stay⟩,
  ⟨1, .zero, .zero, .right, .left⟩,
  ⟨3, .one, .blank, .left, .right⟩,
  ⟨2, .blank, .zero, .left, .stay⟩,
  ⟨0, .zero, .blank, .right, .right⟩,
  ⟨0, .one, .one, .left, .stay⟩,
  ⟨1, .one, .blank, .left, .stay⟩,
  ⟨1, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .one, .left, .stay⟩,
  ⟨3, .one, .blank, .right, .right⟩,
  ⟨4, .one, .zero, .stay, .stay⟩,
  ⟨3, .one, .one, .left, .stay⟩,
  ⟨1, .zero, .zero, .stay, .stay⟩,
  ⟨2, .blank, .blank, .left, .left⟩,
  ⟨4, .blank, .blank, .left, .left⟩,
  ⟨2, .blank, .blank, .left, .right⟩,
  ⟨0, .zero, .blank, .stay, .left⟩,
  ⟨4, .zero, .one, .right, .left⟩,
  ⟨1, .blank, .one, .left, .stay⟩,
  ⟨3, .one, .zero, .stay, .right⟩,
  ⟨3, .one, .blank, .stay, .left⟩,
  ⟨3, .blank, .one, .left, .stay⟩,
  ⟨3, .blank, .zero, .stay, .stay⟩,
  ⟨2, .zero, .blank, .right, .left⟩,
  ⟨3, .blank, .one, .stay, .stay⟩,
  ⟨0, .zero, .one, .left, .left⟩,
  ⟨0, .zero, .one, .left, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
