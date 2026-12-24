import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨0, .zero, .one, .left, .right⟩,
  ⟨4, .zero, .one, .right, .stay⟩,
  ⟨0, .one, .zero, .stay, .left⟩,
  ⟨3, .one, .blank, .right, .left⟩,
  ⟨3, .one, .one, .left, .right⟩,
  ⟨2, .zero, .zero, .stay, .right⟩,
  ⟨3, .blank, .one, .right, .left⟩,
  ⟨1, .zero, .one, .stay, .right⟩,
  ⟨4, .zero, .zero, .stay, .stay⟩,
  ⟨1, .zero, .blank, .stay, .stay⟩,
  ⟨0, .one, .blank, .stay, .right⟩,
  ⟨3, .zero, .zero, .left, .left⟩,
  ⟨2, .one, .one, .left, .stay⟩,
  ⟨0, .zero, .blank, .left, .right⟩,
  ⟨1, .blank, .blank, .left, .stay⟩,
  ⟨0, .one, .zero, .right, .left⟩,
  ⟨2, .one, .one, .right, .right⟩,
  ⟨2, .blank, .one, .left, .stay⟩,
  ⟨3, .blank, .one, .left, .left⟩,
  ⟨3, .blank, .zero, .stay, .stay⟩,
  ⟨1, .one, .blank, .left, .stay⟩,
  ⟨0, .blank, .blank, .right, .left⟩,
  ⟨2, .blank, .blank, .stay, .stay⟩,
  ⟨1, .one, .one, .stay, .right⟩,
  ⟨0, .zero, .one, .right, .stay⟩,
  ⟨4, .zero, .zero, .stay, .right⟩,
  ⟨3, .zero, .zero, .left, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
