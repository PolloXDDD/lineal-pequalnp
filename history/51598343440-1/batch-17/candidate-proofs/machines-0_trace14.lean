import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨1, .zero, .zero, .left, .right⟩,
  ⟨3, .blank, .one, .left, .left⟩,
  ⟨1, .zero, .blank, .left, .right⟩,
  ⟨3, .zero, .zero, .right, .stay⟩,
  ⟨1, .zero, .blank, .left, .right⟩,
  ⟨0, .zero, .blank, .stay, .right⟩,
  ⟨0, .zero, .one, .right, .stay⟩,
  ⟨3, .blank, .blank, .right, .stay⟩,
  ⟨1, .blank, .zero, .stay, .left⟩,
  ⟨4, .zero, .zero, .left, .left⟩,
  ⟨2, .one, .blank, .left, .left⟩,
  ⟨2, .one, .one, .stay, .left⟩,
  ⟨2, .blank, .zero, .stay, .left⟩,
  ⟨3, .one, .zero, .right, .stay⟩,
  ⟨1, .zero, .zero, .stay, .right⟩,
  ⟨0, .blank, .blank, .stay, .left⟩,
  ⟨1, .zero, .one, .left, .right⟩,
  ⟨3, .one, .one, .left, .stay⟩,
  ⟨4, .one, .one, .right, .right⟩,
  ⟨0, .zero, .one, .right, .stay⟩,
  ⟨0, .one, .one, .right, .stay⟩,
  ⟨1, .zero, .zero, .stay, .stay⟩,
  ⟨1, .zero, .zero, .left, .stay⟩,
  ⟨3, .one, .zero, .right, .stay⟩,
  ⟨4, .one, .zero, .left, .right⟩,
  ⟨0, .blank, .blank, .left, .right⟩,
  ⟨4, .zero, .one, .stay, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
