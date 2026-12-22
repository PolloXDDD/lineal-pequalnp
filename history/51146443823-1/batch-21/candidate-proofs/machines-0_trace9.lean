import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨0, .zero, .zero, .stay, .right⟩,
  ⟨2, .blank, .zero, .right, .right⟩,
  ⟨4, .zero, .zero, .right, .left⟩,
  ⟨0, .zero, .blank, .right, .right⟩,
  ⟨0, .zero, .zero, .stay, .left⟩,
  ⟨2, .blank, .one, .left, .right⟩,
  ⟨4, .zero, .blank, .left, .stay⟩,
  ⟨3, .one, .one, .right, .right⟩,
  ⟨3, .blank, .zero, .stay, .right⟩,
  ⟨4, .blank, .one, .left, .stay⟩,
  ⟨3, .blank, .zero, .stay, .left⟩,
  ⟨4, .one, .zero, .left, .right⟩,
  ⟨2, .one, .zero, .left, .stay⟩,
  ⟨1, .blank, .blank, .right, .left⟩,
  ⟨3, .zero, .zero, .stay, .stay⟩,
  ⟨1, .zero, .blank, .right, .right⟩,
  ⟨3, .one, .zero, .stay, .stay⟩,
  ⟨0, .zero, .zero, .left, .stay⟩,
  ⟨2, .zero, .zero, .left, .right⟩,
  ⟨2, .blank, .blank, .right, .stay⟩,
  ⟨0, .zero, .blank, .stay, .left⟩,
  ⟨1, .blank, .one, .stay, .left⟩,
  ⟨4, .blank, .blank, .stay, .stay⟩,
  ⟨3, .one, .zero, .stay, .left⟩,
  ⟨3, .zero, .blank, .left, .left⟩,
  ⟨1, .blank, .zero, .left, .right⟩,
  ⟨0, .blank, .zero, .left, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
