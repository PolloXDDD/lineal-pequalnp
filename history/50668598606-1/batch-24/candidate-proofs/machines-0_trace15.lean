import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨2, .zero, .blank, .stay, .left⟩,
  ⟨1, .blank, .one, .right, .left⟩,
  ⟨3, .zero, .one, .right, .right⟩,
  ⟨4, .one, .blank, .right, .right⟩,
  ⟨2, .zero, .blank, .right, .stay⟩,
  ⟨4, .blank, .one, .stay, .left⟩,
  ⟨4, .zero, .zero, .left, .left⟩,
  ⟨1, .zero, .one, .left, .left⟩,
  ⟨4, .zero, .blank, .right, .stay⟩,
  ⟨0, .blank, .one, .left, .stay⟩,
  ⟨2, .one, .zero, .left, .left⟩,
  ⟨1, .blank, .one, .left, .right⟩,
  ⟨0, .zero, .zero, .right, .stay⟩,
  ⟨2, .blank, .zero, .stay, .left⟩,
  ⟨0, .one, .zero, .right, .right⟩,
  ⟨3, .zero, .zero, .right, .left⟩,
  ⟨3, .one, .one, .stay, .left⟩,
  ⟨0, .blank, .blank, .stay, .left⟩,
  ⟨3, .one, .blank, .left, .stay⟩,
  ⟨0, .one, .zero, .stay, .left⟩,
  ⟨0, .zero, .zero, .left, .stay⟩,
  ⟨4, .zero, .blank, .right, .right⟩,
  ⟨4, .blank, .zero, .stay, .right⟩,
  ⟨1, .blank, .one, .stay, .left⟩,
  ⟨3, .blank, .zero, .right, .right⟩,
  ⟨0, .one, .zero, .left, .stay⟩,
  ⟨2, .zero, .blank, .left, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
