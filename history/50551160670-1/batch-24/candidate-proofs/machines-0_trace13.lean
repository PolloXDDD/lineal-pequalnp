import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨1, .blank, .blank, .left, .right⟩,
  ⟨4, .one, .blank, .right, .left⟩,
  ⟨2, .zero, .one, .stay, .stay⟩,
  ⟨2, .zero, .blank, .left, .right⟩,
  ⟨4, .blank, .zero, .left, .right⟩,
  ⟨4, .blank, .one, .stay, .stay⟩,
  ⟨3, .blank, .blank, .stay, .right⟩,
  ⟨4, .blank, .blank, .left, .left⟩,
  ⟨3, .zero, .blank, .stay, .right⟩,
  ⟨3, .blank, .blank, .right, .stay⟩,
  ⟨1, .one, .blank, .right, .stay⟩,
  ⟨4, .blank, .one, .stay, .right⟩,
  ⟨3, .one, .zero, .left, .left⟩,
  ⟨1, .blank, .zero, .left, .stay⟩,
  ⟨1, .one, .one, .left, .left⟩,
  ⟨0, .one, .one, .left, .right⟩,
  ⟨2, .one, .zero, .right, .stay⟩,
  ⟨4, .blank, .blank, .left, .right⟩,
  ⟨1, .zero, .one, .left, .right⟩,
  ⟨2, .zero, .zero, .stay, .right⟩,
  ⟨0, .zero, .one, .left, .stay⟩,
  ⟨4, .blank, .blank, .right, .stay⟩,
  ⟨0, .zero, .one, .left, .left⟩,
  ⟨1, .blank, .one, .stay, .left⟩,
  ⟨0, .blank, .blank, .stay, .stay⟩,
  ⟨0, .one, .blank, .right, .right⟩,
  ⟨1, .zero, .one, .left, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
