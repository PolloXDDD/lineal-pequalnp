import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨3, .blank, .blank, .left, .left⟩,
  ⟨0, .blank, .blank, .stay, .stay⟩,
  ⟨4, .zero, .one, .right, .left⟩,
  ⟨1, .zero, .zero, .left, .left⟩,
  ⟨1, .zero, .one, .left, .right⟩,
  ⟨3, .one, .zero, .stay, .stay⟩,
  ⟨2, .blank, .blank, .stay, .left⟩,
  ⟨2, .blank, .blank, .stay, .right⟩,
  ⟨2, .zero, .blank, .stay, .left⟩,
  ⟨1, .blank, .blank, .stay, .left⟩,
  ⟨4, .one, .one, .right, .stay⟩,
  ⟨1, .zero, .blank, .stay, .right⟩,
  ⟨0, .blank, .blank, .right, .left⟩,
  ⟨3, .blank, .one, .stay, .stay⟩,
  ⟨0, .blank, .blank, .right, .right⟩,
  ⟨4, .zero, .one, .right, .left⟩,
  ⟨3, .zero, .blank, .right, .right⟩,
  ⟨3, .one, .blank, .left, .right⟩,
  ⟨0, .one, .blank, .right, .left⟩,
  ⟨1, .blank, .blank, .stay, .stay⟩,
  ⟨0, .zero, .one, .left, .stay⟩,
  ⟨0, .blank, .one, .left, .right⟩,
  ⟨2, .blank, .blank, .stay, .left⟩,
  ⟨1, .zero, .blank, .stay, .left⟩,
  ⟨4, .blank, .one, .left, .stay⟩,
  ⟨2, .one, .one, .left, .right⟩,
  ⟨2, .blank, .one, .left, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
