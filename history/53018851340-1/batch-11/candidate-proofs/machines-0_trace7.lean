import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨2, .one, .blank, .left, .left⟩,
  ⟨3, .one, .zero, .right, .right⟩,
  ⟨0, .zero, .one, .right, .left⟩,
  ⟨1, .zero, .blank, .stay, .left⟩,
  ⟨0, .zero, .zero, .stay, .left⟩,
  ⟨0, .blank, .zero, .stay, .stay⟩,
  ⟨3, .one, .zero, .stay, .stay⟩,
  ⟨0, .one, .zero, .stay, .stay⟩,
  ⟨3, .one, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .stay, .left⟩,
  ⟨3, .zero, .zero, .stay, .left⟩,
  ⟨3, .zero, .blank, .right, .stay⟩,
  ⟨4, .zero, .blank, .right, .left⟩,
  ⟨1, .zero, .one, .right, .stay⟩,
  ⟨4, .one, .one, .stay, .stay⟩,
  ⟨2, .zero, .one, .left, .stay⟩,
  ⟨0, .blank, .blank, .stay, .stay⟩,
  ⟨1, .zero, .blank, .right, .left⟩,
  ⟨4, .one, .blank, .right, .left⟩,
  ⟨1, .zero, .blank, .right, .left⟩,
  ⟨4, .blank, .one, .right, .right⟩,
  ⟨1, .blank, .one, .right, .right⟩,
  ⟨1, .one, .blank, .left, .right⟩,
  ⟨1, .one, .one, .stay, .stay⟩,
  ⟨1, .blank, .zero, .right, .stay⟩,
  ⟨0, .zero, .zero, .left, .right⟩,
  ⟨2, .blank, .zero, .left, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
