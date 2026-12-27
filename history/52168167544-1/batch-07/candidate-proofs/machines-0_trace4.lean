import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨3, .blank, .zero, .right, .right⟩,
  ⟨0, .zero, .zero, .left, .stay⟩,
  ⟨2, .zero, .one, .left, .stay⟩,
  ⟨3, .one, .blank, .stay, .left⟩,
  ⟨3, .zero, .one, .stay, .stay⟩,
  ⟨2, .zero, .blank, .right, .right⟩,
  ⟨1, .one, .blank, .left, .right⟩,
  ⟨3, .blank, .zero, .left, .left⟩,
  ⟨1, .zero, .zero, .right, .left⟩,
  ⟨4, .blank, .one, .stay, .left⟩,
  ⟨4, .zero, .one, .left, .right⟩,
  ⟨4, .zero, .blank, .left, .left⟩,
  ⟨3, .zero, .blank, .right, .stay⟩,
  ⟨2, .blank, .blank, .left, .stay⟩,
  ⟨3, .zero, .one, .left, .left⟩,
  ⟨2, .blank, .blank, .right, .left⟩,
  ⟨0, .one, .one, .right, .right⟩,
  ⟨0, .one, .blank, .right, .right⟩,
  ⟨1, .blank, .one, .stay, .stay⟩,
  ⟨2, .zero, .one, .left, .stay⟩,
  ⟨3, .one, .zero, .stay, .stay⟩,
  ⟨1, .blank, .one, .stay, .right⟩,
  ⟨0, .one, .blank, .stay, .left⟩,
  ⟨3, .one, .blank, .right, .left⟩,
  ⟨4, .one, .blank, .right, .stay⟩,
  ⟨0, .blank, .one, .stay, .right⟩,
  ⟨4, .one, .blank, .left, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
