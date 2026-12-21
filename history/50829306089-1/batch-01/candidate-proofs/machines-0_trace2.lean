import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨4, .zero, .one, .left, .stay⟩,
  ⟨2, .one, .one, .left, .right⟩,
  ⟨2, .blank, .one, .left, .right⟩,
  ⟨4, .one, .blank, .left, .right⟩,
  ⟨3, .blank, .one, .stay, .right⟩,
  ⟨4, .one, .one, .stay, .right⟩,
  ⟨1, .zero, .zero, .stay, .right⟩,
  ⟨2, .zero, .zero, .stay, .right⟩,
  ⟨0, .one, .zero, .stay, .right⟩,
  ⟨1, .blank, .zero, .right, .stay⟩,
  ⟨1, .blank, .zero, .right, .left⟩,
  ⟨3, .one, .blank, .stay, .stay⟩,
  ⟨4, .zero, .blank, .stay, .right⟩,
  ⟨1, .zero, .blank, .right, .stay⟩,
  ⟨0, .blank, .blank, .right, .left⟩,
  ⟨4, .blank, .blank, .right, .stay⟩,
  ⟨0, .blank, .blank, .left, .right⟩,
  ⟨3, .one, .blank, .left, .left⟩,
  ⟨4, .blank, .zero, .right, .right⟩,
  ⟨3, .blank, .one, .stay, .right⟩,
  ⟨1, .one, .one, .left, .right⟩,
  ⟨1, .blank, .zero, .stay, .left⟩,
  ⟨0, .one, .zero, .right, .stay⟩,
  ⟨4, .blank, .blank, .left, .stay⟩,
  ⟨3, .blank, .zero, .left, .right⟩,
  ⟨0, .blank, .blank, .right, .stay⟩,
  ⟨2, .zero, .one, .left, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
