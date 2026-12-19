import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨1, .zero, .one, .stay, .right⟩,
  ⟨3, .blank, .blank, .stay, .stay⟩,
  ⟨4, .zero, .zero, .right, .left⟩,
  ⟨0, .blank, .blank, .stay, .stay⟩,
  ⟨2, .one, .blank, .left, .left⟩,
  ⟨3, .zero, .blank, .right, .left⟩,
  ⟨1, .blank, .zero, .left, .left⟩,
  ⟨0, .blank, .zero, .right, .right⟩,
  ⟨3, .blank, .blank, .stay, .left⟩,
  ⟨4, .zero, .blank, .right, .stay⟩,
  ⟨1, .zero, .one, .left, .right⟩,
  ⟨4, .one, .zero, .left, .left⟩,
  ⟨0, .blank, .blank, .right, .left⟩,
  ⟨3, .zero, .zero, .right, .stay⟩,
  ⟨4, .blank, .one, .left, .left⟩,
  ⟨2, .one, .blank, .stay, .left⟩,
  ⟨2, .one, .zero, .stay, .stay⟩,
  ⟨2, .one, .one, .right, .stay⟩,
  ⟨1, .blank, .zero, .right, .stay⟩,
  ⟨3, .zero, .zero, .stay, .right⟩,
  ⟨3, .one, .blank, .right, .stay⟩,
  ⟨4, .zero, .blank, .stay, .left⟩,
  ⟨1, .blank, .one, .left, .left⟩,
  ⟨3, .blank, .one, .right, .stay⟩,
  ⟨3, .blank, .blank, .left, .left⟩,
  ⟨2, .blank, .one, .right, .stay⟩,
  ⟨0, .zero, .zero, .stay, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
