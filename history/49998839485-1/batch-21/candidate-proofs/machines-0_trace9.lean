import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨1, .blank, .zero, .stay, .right⟩,
  ⟨2, .one, .zero, .left, .right⟩,
  ⟨3, .one, .one, .left, .left⟩,
  ⟨0, .zero, .one, .stay, .right⟩,
  ⟨0, .zero, .zero, .left, .stay⟩,
  ⟨0, .one, .blank, .right, .left⟩,
  ⟨1, .one, .one, .right, .stay⟩,
  ⟨1, .blank, .blank, .right, .right⟩,
  ⟨0, .zero, .zero, .stay, .stay⟩,
  ⟨4, .blank, .zero, .left, .stay⟩,
  ⟨2, .zero, .blank, .left, .right⟩,
  ⟨4, .blank, .blank, .stay, .right⟩,
  ⟨0, .zero, .zero, .left, .stay⟩,
  ⟨1, .blank, .zero, .left, .stay⟩,
  ⟨4, .one, .one, .right, .stay⟩,
  ⟨0, .one, .blank, .right, .left⟩,
  ⟨0, .blank, .blank, .left, .left⟩,
  ⟨4, .one, .blank, .right, .stay⟩,
  ⟨4, .blank, .zero, .left, .left⟩,
  ⟨2, .one, .one, .stay, .right⟩,
  ⟨1, .blank, .zero, .left, .stay⟩,
  ⟨1, .one, .one, .left, .right⟩,
  ⟨1, .zero, .one, .stay, .right⟩,
  ⟨2, .zero, .one, .right, .stay⟩,
  ⟨0, .blank, .blank, .stay, .right⟩,
  ⟨4, .zero, .zero, .right, .right⟩,
  ⟨2, .zero, .one, .stay, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
