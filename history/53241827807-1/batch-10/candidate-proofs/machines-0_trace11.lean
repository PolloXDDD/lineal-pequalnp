import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨1, .blank, .blank, .right, .right⟩,
  ⟨1, .zero, .blank, .right, .stay⟩,
  ⟨1, .zero, .blank, .left, .stay⟩,
  ⟨0, .blank, .one, .left, .right⟩,
  ⟨1, .one, .zero, .stay, .right⟩,
  ⟨2, .blank, .one, .stay, .stay⟩,
  ⟨1, .one, .zero, .right, .right⟩,
  ⟨4, .one, .blank, .right, .left⟩,
  ⟨3, .zero, .blank, .stay, .stay⟩,
  ⟨3, .blank, .one, .left, .left⟩,
  ⟨2, .zero, .zero, .stay, .right⟩,
  ⟨2, .zero, .one, .left, .stay⟩,
  ⟨1, .one, .zero, .stay, .right⟩,
  ⟨4, .zero, .blank, .left, .stay⟩,
  ⟨3, .one, .blank, .stay, .stay⟩,
  ⟨1, .one, .one, .left, .right⟩,
  ⟨2, .zero, .blank, .left, .right⟩,
  ⟨4, .zero, .blank, .left, .stay⟩,
  ⟨0, .blank, .zero, .left, .stay⟩,
  ⟨2, .blank, .blank, .right, .stay⟩,
  ⟨0, .blank, .one, .left, .right⟩,
  ⟨3, .zero, .zero, .left, .right⟩,
  ⟨2, .zero, .one, .left, .left⟩,
  ⟨4, .one, .one, .left, .stay⟩,
  ⟨2, .one, .zero, .right, .left⟩,
  ⟨4, .blank, .blank, .stay, .left⟩,
  ⟨4, .zero, .one, .left, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
