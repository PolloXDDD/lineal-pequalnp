import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨0, .one, .zero, .right, .left⟩,
  ⟨2, .blank, .blank, .right, .stay⟩,
  ⟨4, .blank, .one, .left, .left⟩,
  ⟨2, .blank, .blank, .stay, .right⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .blank, .stay, .right⟩,
  ⟨1, .blank, .blank, .right, .right⟩,
  ⟨2, .blank, .blank, .right, .left⟩,
  ⟨1, .zero, .blank, .left, .right⟩,
  ⟨2, .blank, .one, .right, .stay⟩,
  ⟨1, .one, .one, .left, .right⟩,
  ⟨4, .zero, .blank, .right, .left⟩,
  ⟨2, .one, .zero, .stay, .stay⟩,
  ⟨4, .zero, .zero, .right, .stay⟩,
  ⟨0, .one, .one, .stay, .left⟩,
  ⟨1, .one, .one, .stay, .stay⟩,
  ⟨1, .blank, .one, .right, .left⟩,
  ⟨1, .zero, .zero, .left, .right⟩,
  ⟨3, .one, .zero, .stay, .right⟩,
  ⟨4, .zero, .one, .left, .right⟩,
  ⟨2, .zero, .zero, .left, .left⟩,
  ⟨2, .blank, .one, .right, .stay⟩,
  ⟨3, .zero, .blank, .left, .left⟩,
  ⟨4, .one, .one, .left, .right⟩,
  ⟨2, .one, .blank, .stay, .stay⟩,
  ⟨2, .one, .zero, .left, .right⟩,
  ⟨0, .blank, .zero, .stay, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
