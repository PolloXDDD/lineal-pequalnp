import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨2, .zero, .one, .left, .right⟩,
  ⟨1, .zero, .zero, .left, .right⟩,
  ⟨4, .blank, .blank, .left, .left⟩,
  ⟨3, .blank, .one, .right, .stay⟩,
  ⟨3, .one, .blank, .left, .stay⟩,
  ⟨0, .zero, .zero, .stay, .right⟩,
  ⟨2, .blank, .one, .right, .stay⟩,
  ⟨4, .blank, .one, .left, .right⟩,
  ⟨1, .one, .zero, .stay, .stay⟩,
  ⟨3, .zero, .zero, .left, .left⟩,
  ⟨3, .one, .one, .left, .right⟩,
  ⟨1, .one, .zero, .right, .right⟩,
  ⟨2, .blank, .one, .left, .left⟩,
  ⟨4, .blank, .zero, .left, .right⟩,
  ⟨4, .blank, .blank, .stay, .right⟩,
  ⟨2, .zero, .zero, .right, .left⟩,
  ⟨3, .blank, .zero, .right, .stay⟩,
  ⟨4, .blank, .zero, .left, .left⟩,
  ⟨0, .zero, .one, .left, .stay⟩,
  ⟨4, .one, .zero, .right, .stay⟩,
  ⟨4, .zero, .zero, .right, .right⟩,
  ⟨2, .one, .blank, .right, .stay⟩,
  ⟨0, .zero, .one, .right, .stay⟩,
  ⟨2, .one, .one, .left, .stay⟩,
  ⟨1, .zero, .one, .right, .stay⟩,
  ⟨2, .one, .blank, .right, .right⟩,
  ⟨4, .zero, .blank, .left, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
