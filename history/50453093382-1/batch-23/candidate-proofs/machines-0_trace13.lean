import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨1, .blank, .zero, .right, .right⟩,
  ⟨0, .blank, .zero, .left, .right⟩,
  ⟨3, .blank, .blank, .right, .left⟩,
  ⟨0, .zero, .zero, .right, .left⟩,
  ⟨0, .one, .one, .stay, .right⟩,
  ⟨3, .zero, .blank, .left, .left⟩,
  ⟨3, .zero, .one, .right, .right⟩,
  ⟨4, .zero, .one, .left, .right⟩,
  ⟨0, .blank, .one, .left, .left⟩,
  ⟨4, .blank, .blank, .left, .stay⟩,
  ⟨4, .zero, .blank, .right, .right⟩,
  ⟨0, .zero, .blank, .right, .stay⟩,
  ⟨0, .zero, .one, .stay, .left⟩,
  ⟨4, .zero, .one, .stay, .left⟩,
  ⟨2, .blank, .zero, .right, .left⟩,
  ⟨2, .zero, .zero, .left, .stay⟩,
  ⟨2, .blank, .blank, .right, .right⟩,
  ⟨0, .zero, .zero, .right, .left⟩,
  ⟨0, .zero, .blank, .left, .left⟩,
  ⟨1, .one, .zero, .left, .left⟩,
  ⟨0, .blank, .zero, .left, .stay⟩,
  ⟨2, .one, .blank, .left, .stay⟩,
  ⟨0, .zero, .blank, .left, .left⟩,
  ⟨4, .zero, .blank, .left, .left⟩,
  ⟨3, .blank, .blank, .stay, .stay⟩,
  ⟨0, .one, .blank, .stay, .stay⟩,
  ⟨2, .blank, .blank, .right, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
