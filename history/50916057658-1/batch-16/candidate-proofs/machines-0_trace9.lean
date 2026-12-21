import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨2, .blank, .zero, .stay, .stay⟩,
  ⟨3, .one, .zero, .stay, .left⟩,
  ⟨1, .one, .one, .stay, .left⟩,
  ⟨3, .blank, .one, .right, .stay⟩,
  ⟨4, .one, .zero, .right, .right⟩,
  ⟨4, .zero, .one, .right, .stay⟩,
  ⟨1, .zero, .blank, .left, .left⟩,
  ⟨3, .blank, .blank, .left, .left⟩,
  ⟨2, .one, .one, .right, .right⟩,
  ⟨0, .one, .one, .left, .left⟩,
  ⟨4, .zero, .blank, .right, .left⟩,
  ⟨1, .blank, .zero, .left, .left⟩,
  ⟨4, .blank, .zero, .stay, .left⟩,
  ⟨2, .blank, .zero, .left, .left⟩,
  ⟨1, .blank, .blank, .left, .left⟩,
  ⟨4, .one, .blank, .stay, .left⟩,
  ⟨0, .blank, .one, .stay, .left⟩,
  ⟨4, .one, .one, .stay, .stay⟩,
  ⟨1, .zero, .zero, .left, .left⟩,
  ⟨3, .blank, .zero, .left, .stay⟩,
  ⟨3, .blank, .one, .left, .stay⟩,
  ⟨4, .one, .zero, .left, .stay⟩,
  ⟨0, .one, .blank, .right, .right⟩,
  ⟨4, .blank, .blank, .left, .left⟩,
  ⟨0, .zero, .blank, .right, .left⟩,
  ⟨0, .zero, .zero, .stay, .left⟩,
  ⟨2, .zero, .zero, .left, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
