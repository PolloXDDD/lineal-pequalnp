import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨3, .zero, .zero, .right, .right⟩,
  ⟨0, .zero, .zero, .right, .left⟩,
  ⟨2, .zero, .zero, .right, .right⟩,
  ⟨0, .one, .one, .right, .left⟩,
  ⟨0, .one, .blank, .stay, .right⟩,
  ⟨0, .one, .blank, .right, .right⟩,
  ⟨1, .one, .blank, .right, .stay⟩,
  ⟨4, .blank, .blank, .stay, .left⟩,
  ⟨2, .one, .blank, .right, .left⟩,
  ⟨0, .zero, .one, .stay, .left⟩,
  ⟨4, .zero, .blank, .left, .stay⟩,
  ⟨0, .zero, .zero, .stay, .stay⟩,
  ⟨3, .one, .one, .right, .right⟩,
  ⟨2, .blank, .one, .stay, .stay⟩,
  ⟨3, .one, .blank, .stay, .left⟩,
  ⟨1, .one, .blank, .right, .right⟩,
  ⟨1, .blank, .blank, .left, .stay⟩,
  ⟨1, .one, .blank, .stay, .right⟩,
  ⟨0, .one, .one, .stay, .left⟩,
  ⟨0, .one, .zero, .right, .right⟩,
  ⟨0, .zero, .zero, .left, .stay⟩,
  ⟨0, .zero, .blank, .left, .left⟩,
  ⟨3, .blank, .zero, .left, .right⟩,
  ⟨4, .one, .one, .stay, .left⟩,
  ⟨0, .one, .blank, .stay, .left⟩,
  ⟨2, .blank, .one, .right, .right⟩,
  ⟨1, .one, .one, .stay, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
