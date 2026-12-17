import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨0, .one, .blank, .right, .stay⟩,
  ⟨3, .one, .one, .right, .stay⟩,
  ⟨0, .blank, .one, .stay, .right⟩,
  ⟨3, .blank, .zero, .stay, .right⟩,
  ⟨1, .blank, .zero, .left, .left⟩,
  ⟨0, .zero, .blank, .stay, .right⟩,
  ⟨2, .blank, .one, .left, .right⟩,
  ⟨3, .blank, .zero, .right, .stay⟩,
  ⟨4, .blank, .blank, .right, .right⟩,
  ⟨0, .blank, .zero, .left, .left⟩,
  ⟨3, .zero, .blank, .left, .right⟩,
  ⟨4, .blank, .one, .left, .stay⟩,
  ⟨2, .zero, .one, .right, .stay⟩,
  ⟨3, .one, .one, .left, .left⟩,
  ⟨3, .zero, .blank, .right, .right⟩,
  ⟨0, .zero, .blank, .stay, .right⟩,
  ⟨4, .zero, .blank, .right, .stay⟩,
  ⟨2, .zero, .blank, .left, .right⟩,
  ⟨2, .one, .zero, .left, .right⟩,
  ⟨2, .blank, .blank, .stay, .right⟩,
  ⟨1, .blank, .zero, .stay, .right⟩,
  ⟨4, .zero, .blank, .right, .stay⟩,
  ⟨2, .blank, .blank, .left, .stay⟩,
  ⟨3, .blank, .zero, .left, .right⟩,
  ⟨4, .zero, .zero, .left, .stay⟩,
  ⟨0, .zero, .blank, .stay, .right⟩,
  ⟨1, .zero, .blank, .stay, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
