import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨2, .zero, .blank, .left, .left⟩,
  ⟨0, .zero, .zero, .right, .left⟩,
  ⟨4, .one, .blank, .right, .right⟩,
  ⟨3, .one, .blank, .right, .stay⟩,
  ⟨4, .zero, .blank, .left, .left⟩,
  ⟨4, .blank, .one, .left, .stay⟩,
  ⟨4, .one, .one, .left, .right⟩,
  ⟨3, .blank, .one, .left, .right⟩,
  ⟨0, .blank, .zero, .stay, .left⟩,
  ⟨4, .blank, .one, .right, .right⟩,
  ⟨1, .zero, .blank, .left, .left⟩,
  ⟨2, .zero, .one, .right, .stay⟩,
  ⟨4, .one, .blank, .right, .right⟩,
  ⟨3, .one, .one, .left, .stay⟩,
  ⟨4, .one, .blank, .stay, .left⟩,
  ⟨4, .zero, .one, .left, .stay⟩,
  ⟨1, .blank, .zero, .right, .stay⟩,
  ⟨3, .one, .one, .left, .stay⟩,
  ⟨4, .one, .one, .stay, .right⟩,
  ⟨1, .zero, .zero, .stay, .left⟩,
  ⟨3, .one, .one, .left, .left⟩,
  ⟨4, .zero, .zero, .left, .right⟩,
  ⟨1, .blank, .one, .left, .left⟩,
  ⟨2, .one, .one, .left, .right⟩,
  ⟨2, .zero, .one, .right, .stay⟩,
  ⟨0, .blank, .one, .left, .right⟩,
  ⟨4, .blank, .blank, .right, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
