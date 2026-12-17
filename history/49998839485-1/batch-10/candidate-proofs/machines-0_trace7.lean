import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨3, .blank, .zero, .stay, .right⟩,
  ⟨2, .zero, .blank, .right, .left⟩,
  ⟨1, .zero, .blank, .right, .stay⟩,
  ⟨2, .blank, .blank, .right, .stay⟩,
  ⟨2, .blank, .blank, .right, .right⟩,
  ⟨4, .zero, .zero, .left, .right⟩,
  ⟨3, .blank, .zero, .right, .stay⟩,
  ⟨2, .blank, .one, .right, .stay⟩,
  ⟨0, .blank, .blank, .right, .left⟩,
  ⟨3, .one, .blank, .right, .right⟩,
  ⟨2, .blank, .zero, .right, .stay⟩,
  ⟨0, .zero, .blank, .stay, .right⟩,
  ⟨3, .zero, .one, .stay, .left⟩,
  ⟨3, .zero, .one, .left, .right⟩,
  ⟨4, .zero, .zero, .stay, .left⟩,
  ⟨4, .zero, .one, .left, .left⟩,
  ⟨1, .blank, .blank, .right, .right⟩,
  ⟨3, .zero, .one, .right, .stay⟩,
  ⟨2, .blank, .zero, .left, .right⟩,
  ⟨0, .blank, .blank, .left, .left⟩,
  ⟨4, .blank, .zero, .stay, .left⟩,
  ⟨4, .one, .blank, .stay, .right⟩,
  ⟨0, .zero, .one, .stay, .left⟩,
  ⟨4, .blank, .one, .right, .stay⟩,
  ⟨3, .one, .blank, .right, .left⟩,
  ⟨1, .blank, .one, .stay, .stay⟩,
  ⟨0, .one, .blank, .right, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
