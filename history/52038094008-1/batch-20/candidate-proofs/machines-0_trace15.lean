import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨1, .blank, .zero, .stay, .right⟩,
  ⟨3, .zero, .one, .left, .stay⟩,
  ⟨4, .blank, .zero, .left, .stay⟩,
  ⟨3, .blank, .blank, .right, .left⟩,
  ⟨4, .zero, .zero, .left, .right⟩,
  ⟨3, .zero, .blank, .right, .stay⟩,
  ⟨1, .blank, .one, .right, .right⟩,
  ⟨1, .one, .one, .right, .left⟩,
  ⟨4, .blank, .blank, .stay, .left⟩,
  ⟨1, .zero, .one, .right, .stay⟩,
  ⟨4, .blank, .blank, .left, .left⟩,
  ⟨2, .zero, .one, .left, .stay⟩,
  ⟨1, .zero, .zero, .stay, .left⟩,
  ⟨1, .zero, .one, .stay, .left⟩,
  ⟨4, .zero, .blank, .right, .right⟩,
  ⟨2, .zero, .blank, .stay, .left⟩,
  ⟨0, .blank, .blank, .stay, .left⟩,
  ⟨1, .zero, .one, .right, .left⟩,
  ⟨0, .one, .one, .right, .stay⟩,
  ⟨1, .one, .blank, .stay, .stay⟩,
  ⟨4, .one, .one, .stay, .left⟩,
  ⟨0, .zero, .one, .stay, .right⟩,
  ⟨1, .one, .one, .left, .left⟩,
  ⟨0, .zero, .one, .stay, .right⟩,
  ⟨3, .zero, .blank, .left, .stay⟩,
  ⟨0, .blank, .zero, .right, .stay⟩,
  ⟨1, .one, .zero, .right, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
