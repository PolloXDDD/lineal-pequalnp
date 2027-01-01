import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨2, .blank, .one, .left, .right⟩,
  ⟨3, .zero, .one, .right, .right⟩,
  ⟨4, .blank, .blank, .right, .right⟩,
  ⟨4, .one, .zero, .right, .stay⟩,
  ⟨1, .blank, .zero, .left, .right⟩,
  ⟨0, .zero, .one, .right, .right⟩,
  ⟨4, .zero, .one, .right, .right⟩,
  ⟨1, .zero, .one, .left, .left⟩,
  ⟨1, .zero, .one, .stay, .stay⟩,
  ⟨4, .blank, .one, .right, .left⟩,
  ⟨3, .zero, .one, .left, .left⟩,
  ⟨3, .one, .blank, .stay, .right⟩,
  ⟨2, .blank, .blank, .right, .stay⟩,
  ⟨4, .one, .zero, .left, .left⟩,
  ⟨4, .one, .zero, .stay, .left⟩,
  ⟨3, .zero, .blank, .right, .stay⟩,
  ⟨2, .one, .blank, .stay, .left⟩,
  ⟨0, .blank, .blank, .right, .stay⟩,
  ⟨0, .one, .blank, .right, .stay⟩,
  ⟨2, .zero, .zero, .right, .right⟩,
  ⟨0, .one, .zero, .stay, .left⟩,
  ⟨0, .blank, .zero, .right, .left⟩,
  ⟨3, .blank, .one, .right, .right⟩,
  ⟨0, .blank, .one, .left, .stay⟩,
  ⟨3, .blank, .zero, .stay, .right⟩,
  ⟨1, .one, .one, .right, .right⟩,
  ⟨2, .blank, .blank, .stay, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
