import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨4, .zero, .zero, .left, .right⟩,
  ⟨1, .one, .blank, .right, .stay⟩,
  ⟨0, .one, .zero, .right, .stay⟩,
  ⟨4, .blank, .one, .right, .right⟩,
  ⟨4, .blank, .blank, .stay, .right⟩,
  ⟨4, .one, .blank, .right, .right⟩,
  ⟨2, .zero, .one, .right, .stay⟩,
  ⟨0, .one, .one, .right, .right⟩,
  ⟨1, .one, .zero, .right, .right⟩,
  ⟨0, .blank, .zero, .stay, .left⟩,
  ⟨1, .one, .zero, .left, .stay⟩,
  ⟨2, .one, .blank, .left, .right⟩,
  ⟨3, .zero, .zero, .left, .stay⟩,
  ⟨3, .blank, .zero, .left, .right⟩,
  ⟨4, .zero, .blank, .left, .stay⟩,
  ⟨4, .one, .one, .stay, .left⟩,
  ⟨1, .one, .zero, .left, .stay⟩,
  ⟨2, .blank, .blank, .left, .left⟩,
  ⟨3, .one, .zero, .right, .left⟩,
  ⟨0, .zero, .blank, .left, .left⟩,
  ⟨0, .blank, .one, .right, .left⟩,
  ⟨2, .blank, .one, .right, .right⟩,
  ⟨2, .zero, .one, .right, .left⟩,
  ⟨0, .blank, .blank, .left, .stay⟩,
  ⟨2, .blank, .blank, .stay, .right⟩,
  ⟨4, .blank, .zero, .left, .right⟩,
  ⟨1, .zero, .zero, .stay, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
