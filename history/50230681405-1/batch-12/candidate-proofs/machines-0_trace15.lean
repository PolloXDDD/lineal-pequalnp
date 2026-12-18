import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨4, .one, .blank, .left, .right⟩,
  ⟨3, .one, .blank, .right, .left⟩,
  ⟨3, .one, .zero, .right, .left⟩,
  ⟨3, .one, .zero, .stay, .left⟩,
  ⟨3, .blank, .blank, .right, .right⟩,
  ⟨4, .zero, .one, .stay, .right⟩,
  ⟨0, .zero, .one, .left, .right⟩,
  ⟨2, .blank, .blank, .right, .stay⟩,
  ⟨4, .zero, .blank, .stay, .right⟩,
  ⟨4, .zero, .one, .right, .right⟩,
  ⟨3, .zero, .blank, .right, .stay⟩,
  ⟨3, .one, .one, .stay, .right⟩,
  ⟨1, .one, .zero, .stay, .right⟩,
  ⟨3, .one, .zero, .left, .right⟩,
  ⟨3, .blank, .one, .left, .right⟩,
  ⟨3, .zero, .blank, .stay, .stay⟩,
  ⟨0, .zero, .blank, .right, .right⟩,
  ⟨0, .blank, .one, .left, .stay⟩,
  ⟨1, .blank, .one, .left, .stay⟩,
  ⟨4, .zero, .zero, .stay, .stay⟩,
  ⟨0, .blank, .one, .stay, .right⟩,
  ⟨2, .one, .one, .stay, .left⟩,
  ⟨2, .zero, .one, .left, .right⟩,
  ⟨1, .zero, .blank, .left, .stay⟩,
  ⟨2, .one, .blank, .right, .right⟩,
  ⟨4, .zero, .one, .right, .right⟩,
  ⟨1, .blank, .blank, .left, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
