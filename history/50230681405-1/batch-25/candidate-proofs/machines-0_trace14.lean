import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨4, .one, .blank, .right, .left⟩,
  ⟨0, .one, .zero, .stay, .left⟩,
  ⟨2, .blank, .one, .left, .left⟩,
  ⟨2, .one, .blank, .stay, .right⟩,
  ⟨4, .one, .one, .right, .left⟩,
  ⟨3, .blank, .zero, .stay, .left⟩,
  ⟨0, .zero, .zero, .left, .right⟩,
  ⟨0, .blank, .one, .right, .stay⟩,
  ⟨3, .zero, .blank, .stay, .left⟩,
  ⟨1, .blank, .one, .left, .left⟩,
  ⟨1, .one, .one, .right, .right⟩,
  ⟨4, .blank, .zero, .stay, .right⟩,
  ⟨4, .zero, .blank, .left, .stay⟩,
  ⟨0, .blank, .one, .left, .stay⟩,
  ⟨1, .zero, .one, .stay, .stay⟩,
  ⟨3, .blank, .one, .right, .stay⟩,
  ⟨4, .one, .one, .right, .left⟩,
  ⟨2, .one, .one, .left, .right⟩,
  ⟨0, .zero, .blank, .left, .right⟩,
  ⟨2, .zero, .one, .stay, .stay⟩,
  ⟨1, .zero, .blank, .stay, .stay⟩,
  ⟨2, .blank, .blank, .left, .left⟩,
  ⟨4, .blank, .zero, .left, .right⟩,
  ⟨2, .zero, .blank, .stay, .right⟩,
  ⟨0, .blank, .blank, .right, .stay⟩,
  ⟨1, .one, .zero, .left, .left⟩,
  ⟨0, .zero, .blank, .left, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
