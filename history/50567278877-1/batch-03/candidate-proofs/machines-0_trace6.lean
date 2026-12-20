import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨4, .zero, .zero, .left, .left⟩,
  ⟨3, .one, .blank, .stay, .left⟩,
  ⟨0, .one, .zero, .right, .left⟩,
  ⟨0, .one, .one, .left, .left⟩,
  ⟨1, .blank, .one, .left, .left⟩,
  ⟨4, .zero, .zero, .left, .stay⟩,
  ⟨1, .blank, .zero, .right, .left⟩,
  ⟨3, .zero, .zero, .stay, .right⟩,
  ⟨2, .one, .zero, .stay, .right⟩,
  ⟨0, .zero, .blank, .stay, .right⟩,
  ⟨4, .one, .zero, .stay, .right⟩,
  ⟨1, .zero, .blank, .left, .left⟩,
  ⟨0, .zero, .zero, .right, .stay⟩,
  ⟨1, .zero, .blank, .left, .stay⟩,
  ⟨4, .blank, .zero, .right, .stay⟩,
  ⟨3, .blank, .zero, .left, .stay⟩,
  ⟨0, .zero, .zero, .stay, .stay⟩,
  ⟨3, .one, .one, .right, .stay⟩,
  ⟨0, .one, .zero, .right, .left⟩,
  ⟨0, .one, .zero, .right, .right⟩,
  ⟨3, .zero, .zero, .right, .left⟩,
  ⟨4, .zero, .blank, .left, .right⟩,
  ⟨3, .zero, .blank, .right, .right⟩,
  ⟨3, .blank, .zero, .stay, .right⟩,
  ⟨0, .blank, .zero, .left, .right⟩,
  ⟨2, .blank, .zero, .stay, .left⟩,
  ⟨2, .zero, .zero, .right, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
