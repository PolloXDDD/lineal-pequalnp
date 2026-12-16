import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨2, .one, .one, .stay, .stay⟩,
  ⟨3, .blank, .one, .right, .right⟩,
  ⟨0, .blank, .blank, .right, .left⟩,
  ⟨2, .zero, .zero, .stay, .right⟩,
  ⟨0, .zero, .zero, .stay, .stay⟩,
  ⟨3, .one, .zero, .stay, .left⟩,
  ⟨4, .blank, .one, .right, .left⟩,
  ⟨0, .one, .one, .stay, .left⟩,
  ⟨3, .one, .blank, .stay, .right⟩,
  ⟨3, .blank, .zero, .right, .right⟩,
  ⟨3, .blank, .one, .right, .stay⟩,
  ⟨3, .blank, .one, .stay, .right⟩,
  ⟨2, .one, .blank, .left, .right⟩,
  ⟨4, .blank, .one, .right, .right⟩,
  ⟨4, .blank, .one, .stay, .left⟩,
  ⟨0, .zero, .zero, .left, .stay⟩,
  ⟨1, .blank, .one, .stay, .left⟩,
  ⟨4, .zero, .blank, .left, .right⟩,
  ⟨3, .one, .zero, .stay, .left⟩,
  ⟨2, .zero, .blank, .right, .right⟩,
  ⟨0, .one, .one, .left, .left⟩,
  ⟨2, .one, .blank, .stay, .right⟩,
  ⟨1, .zero, .one, .right, .left⟩,
  ⟨0, .one, .zero, .right, .left⟩,
  ⟨3, .zero, .zero, .stay, .right⟩,
  ⟨4, .blank, .zero, .right, .right⟩,
  ⟨0, .blank, .one, .stay, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
