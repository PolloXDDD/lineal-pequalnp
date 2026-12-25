import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨0, .blank, .one, .left, .left⟩,
  ⟨3, .one, .one, .left, .left⟩,
  ⟨1, .blank, .zero, .stay, .right⟩,
  ⟨1, .zero, .zero, .left, .right⟩,
  ⟨4, .zero, .zero, .stay, .stay⟩,
  ⟨0, .blank, .blank, .stay, .stay⟩,
  ⟨2, .blank, .blank, .left, .left⟩,
  ⟨0, .blank, .blank, .right, .right⟩,
  ⟨4, .zero, .one, .stay, .right⟩,
  ⟨0, .blank, .blank, .left, .stay⟩,
  ⟨3, .blank, .zero, .stay, .left⟩,
  ⟨3, .blank, .blank, .right, .stay⟩,
  ⟨3, .one, .one, .stay, .stay⟩,
  ⟨1, .zero, .one, .right, .left⟩,
  ⟨3, .one, .zero, .stay, .right⟩,
  ⟨1, .zero, .blank, .stay, .right⟩,
  ⟨1, .blank, .blank, .left, .left⟩,
  ⟨3, .zero, .zero, .stay, .stay⟩,
  ⟨4, .one, .zero, .right, .right⟩,
  ⟨4, .blank, .one, .left, .left⟩,
  ⟨3, .zero, .one, .right, .stay⟩,
  ⟨3, .one, .blank, .right, .right⟩,
  ⟨0, .one, .one, .right, .left⟩,
  ⟨4, .blank, .zero, .right, .right⟩,
  ⟨2, .blank, .zero, .left, .left⟩,
  ⟨4, .blank, .blank, .left, .right⟩,
  ⟨3, .blank, .zero, .stay, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
