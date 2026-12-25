import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨0, .blank, .zero, .left, .right⟩,
  ⟨0, .one, .blank, .stay, .left⟩,
  ⟨1, .one, .blank, .stay, .stay⟩,
  ⟨4, .one, .blank, .right, .stay⟩,
  ⟨2, .zero, .one, .right, .right⟩,
  ⟨0, .blank, .one, .stay, .left⟩,
  ⟨3, .one, .zero, .left, .right⟩,
  ⟨4, .zero, .one, .right, .stay⟩,
  ⟨0, .blank, .blank, .stay, .right⟩,
  ⟨2, .one, .blank, .left, .right⟩,
  ⟨0, .one, .zero, .stay, .right⟩,
  ⟨2, .zero, .zero, .stay, .left⟩,
  ⟨4, .blank, .blank, .right, .stay⟩,
  ⟨0, .blank, .zero, .stay, .right⟩,
  ⟨1, .zero, .one, .left, .right⟩,
  ⟨0, .one, .blank, .left, .left⟩,
  ⟨4, .one, .blank, .right, .stay⟩,
  ⟨2, .one, .one, .stay, .right⟩,
  ⟨3, .one, .zero, .stay, .left⟩,
  ⟨2, .one, .one, .left, .right⟩,
  ⟨0, .blank, .one, .left, .left⟩,
  ⟨1, .zero, .blank, .right, .right⟩,
  ⟨0, .one, .one, .right, .left⟩,
  ⟨1, .zero, .blank, .left, .stay⟩,
  ⟨2, .zero, .one, .right, .stay⟩,
  ⟨4, .blank, .one, .left, .left⟩,
  ⟨0, .zero, .one, .left, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
