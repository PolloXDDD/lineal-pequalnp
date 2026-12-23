import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨4, .one, .one, .left, .right⟩,
  ⟨0, .zero, .blank, .left, .left⟩,
  ⟨4, .blank, .blank, .right, .stay⟩,
  ⟨4, .one, .blank, .left, .stay⟩,
  ⟨4, .blank, .one, .left, .stay⟩,
  ⟨0, .blank, .one, .right, .left⟩,
  ⟨0, .blank, .one, .right, .right⟩,
  ⟨1, .blank, .zero, .right, .right⟩,
  ⟨0, .blank, .one, .left, .right⟩,
  ⟨3, .zero, .one, .right, .right⟩,
  ⟨0, .blank, .one, .right, .right⟩,
  ⟨2, .zero, .blank, .right, .stay⟩,
  ⟨2, .zero, .one, .right, .stay⟩,
  ⟨1, .blank, .one, .left, .left⟩,
  ⟨0, .zero, .zero, .right, .left⟩,
  ⟨3, .blank, .one, .stay, .left⟩,
  ⟨4, .zero, .blank, .stay, .stay⟩,
  ⟨0, .blank, .zero, .stay, .right⟩,
  ⟨2, .one, .one, .stay, .left⟩,
  ⟨2, .one, .one, .stay, .left⟩,
  ⟨2, .blank, .one, .left, .left⟩,
  ⟨0, .one, .one, .right, .left⟩,
  ⟨1, .zero, .blank, .right, .left⟩,
  ⟨3, .blank, .zero, .right, .stay⟩,
  ⟨2, .zero, .zero, .stay, .left⟩,
  ⟨1, .blank, .zero, .stay, .right⟩,
  ⟨4, .blank, .zero, .stay, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
