import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨2, .one, .one, .left, .right⟩,
  ⟨4, .one, .zero, .left, .right⟩,
  ⟨2, .one, .blank, .left, .stay⟩,
  ⟨3, .one, .zero, .stay, .left⟩,
  ⟨1, .zero, .one, .right, .stay⟩,
  ⟨0, .blank, .blank, .right, .left⟩,
  ⟨2, .zero, .blank, .stay, .left⟩,
  ⟨4, .zero, .zero, .right, .stay⟩,
  ⟨4, .zero, .zero, .left, .right⟩,
  ⟨3, .blank, .zero, .stay, .left⟩,
  ⟨2, .zero, .blank, .left, .right⟩,
  ⟨1, .one, .one, .left, .left⟩,
  ⟨0, .zero, .blank, .stay, .left⟩,
  ⟨2, .blank, .zero, .left, .left⟩,
  ⟨3, .blank, .zero, .stay, .left⟩,
  ⟨4, .blank, .one, .right, .right⟩,
  ⟨2, .zero, .one, .right, .stay⟩,
  ⟨4, .one, .blank, .stay, .left⟩,
  ⟨2, .one, .one, .stay, .left⟩,
  ⟨3, .one, .blank, .stay, .left⟩,
  ⟨1, .zero, .blank, .left, .right⟩,
  ⟨0, .one, .one, .stay, .left⟩,
  ⟨4, .blank, .blank, .left, .left⟩,
  ⟨1, .blank, .zero, .stay, .right⟩,
  ⟨4, .zero, .zero, .stay, .left⟩,
  ⟨0, .blank, .blank, .left, .left⟩,
  ⟨1, .blank, .blank, .left, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
