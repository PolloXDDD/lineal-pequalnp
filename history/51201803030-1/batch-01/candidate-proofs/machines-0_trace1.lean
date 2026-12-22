import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨1, .one, .zero, .left, .left⟩,
  ⟨2, .zero, .zero, .left, .right⟩,
  ⟨4, .zero, .blank, .right, .right⟩,
  ⟨4, .one, .zero, .right, .right⟩,
  ⟨4, .blank, .one, .stay, .right⟩,
  ⟨0, .zero, .zero, .right, .left⟩,
  ⟨0, .zero, .zero, .right, .stay⟩,
  ⟨0, .blank, .one, .stay, .left⟩,
  ⟨1, .blank, .blank, .left, .stay⟩,
  ⟨2, .blank, .one, .left, .right⟩,
  ⟨4, .one, .blank, .stay, .left⟩,
  ⟨2, .one, .blank, .left, .stay⟩,
  ⟨3, .one, .blank, .stay, .right⟩,
  ⟨1, .blank, .blank, .stay, .stay⟩,
  ⟨3, .zero, .zero, .right, .right⟩,
  ⟨2, .blank, .zero, .right, .left⟩,
  ⟨4, .one, .blank, .right, .left⟩,
  ⟨0, .blank, .blank, .stay, .left⟩,
  ⟨2, .one, .one, .right, .stay⟩,
  ⟨2, .blank, .one, .stay, .stay⟩,
  ⟨2, .zero, .one, .right, .stay⟩,
  ⟨4, .one, .blank, .left, .left⟩,
  ⟨1, .blank, .blank, .right, .left⟩,
  ⟨3, .one, .blank, .right, .left⟩,
  ⟨3, .blank, .blank, .stay, .right⟩,
  ⟨3, .zero, .one, .stay, .left⟩,
  ⟨0, .blank, .one, .left, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
