import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨4, .blank, .zero, .right, .right⟩,
  ⟨0, .blank, .blank, .left, .stay⟩,
  ⟨1, .blank, .zero, .stay, .right⟩,
  ⟨2, .one, .zero, .right, .right⟩,
  ⟨4, .blank, .blank, .left, .left⟩,
  ⟨0, .one, .blank, .right, .right⟩,
  ⟨0, .zero, .blank, .stay, .left⟩,
  ⟨0, .one, .one, .right, .right⟩,
  ⟨4, .one, .zero, .stay, .left⟩,
  ⟨4, .zero, .one, .right, .right⟩,
  ⟨4, .one, .blank, .left, .stay⟩,
  ⟨2, .one, .one, .stay, .stay⟩,
  ⟨0, .one, .zero, .right, .left⟩,
  ⟨0, .blank, .zero, .right, .right⟩,
  ⟨3, .one, .blank, .left, .left⟩,
  ⟨3, .blank, .blank, .right, .right⟩,
  ⟨0, .one, .one, .left, .stay⟩,
  ⟨0, .zero, .blank, .right, .left⟩,
  ⟨0, .one, .zero, .left, .stay⟩,
  ⟨3, .zero, .one, .right, .stay⟩,
  ⟨2, .blank, .one, .right, .stay⟩,
  ⟨2, .zero, .zero, .left, .right⟩,
  ⟨1, .blank, .zero, .stay, .left⟩,
  ⟨0, .zero, .one, .right, .right⟩,
  ⟨0, .zero, .blank, .right, .left⟩,
  ⟨2, .zero, .blank, .right, .right⟩,
  ⟨4, .zero, .zero, .left, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
