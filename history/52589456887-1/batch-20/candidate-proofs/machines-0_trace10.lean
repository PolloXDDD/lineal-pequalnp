import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨2, .zero, .blank, .left, .left⟩,
  ⟨3, .zero, .blank, .stay, .left⟩,
  ⟨3, .one, .one, .right, .right⟩,
  ⟨0, .zero, .blank, .left, .stay⟩,
  ⟨2, .zero, .blank, .right, .left⟩,
  ⟨0, .one, .zero, .right, .right⟩,
  ⟨0, .blank, .zero, .right, .left⟩,
  ⟨1, .zero, .blank, .left, .right⟩,
  ⟨2, .blank, .one, .left, .left⟩,
  ⟨2, .one, .blank, .stay, .left⟩,
  ⟨0, .zero, .one, .stay, .right⟩,
  ⟨2, .blank, .zero, .stay, .right⟩,
  ⟨1, .blank, .one, .left, .left⟩,
  ⟨2, .blank, .zero, .stay, .right⟩,
  ⟨0, .one, .blank, .stay, .stay⟩,
  ⟨4, .zero, .zero, .right, .left⟩,
  ⟨3, .one, .blank, .stay, .stay⟩,
  ⟨4, .zero, .zero, .right, .left⟩,
  ⟨4, .one, .blank, .left, .right⟩,
  ⟨0, .zero, .one, .right, .stay⟩,
  ⟨3, .zero, .zero, .stay, .left⟩,
  ⟨4, .zero, .zero, .stay, .right⟩,
  ⟨0, .one, .zero, .stay, .right⟩,
  ⟨0, .one, .one, .left, .right⟩,
  ⟨1, .zero, .zero, .stay, .stay⟩,
  ⟨4, .blank, .zero, .stay, .left⟩,
  ⟨0, .one, .zero, .left, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
