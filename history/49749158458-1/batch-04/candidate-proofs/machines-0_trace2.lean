import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨2, .one, .blank, .left, .left⟩,
  ⟨3, .blank, .blank, .left, .stay⟩,
  ⟨1, .blank, .blank, .right, .right⟩,
  ⟨2, .zero, .one, .stay, .left⟩,
  ⟨1, .blank, .zero, .left, .stay⟩,
  ⟨4, .one, .blank, .right, .stay⟩,
  ⟨3, .blank, .one, .stay, .stay⟩,
  ⟨4, .one, .blank, .stay, .stay⟩,
  ⟨3, .blank, .blank, .right, .stay⟩,
  ⟨1, .zero, .zero, .left, .stay⟩,
  ⟨4, .zero, .zero, .right, .left⟩,
  ⟨4, .zero, .one, .left, .left⟩,
  ⟨4, .one, .one, .left, .right⟩,
  ⟨0, .blank, .one, .left, .right⟩,
  ⟨2, .zero, .zero, .right, .left⟩,
  ⟨3, .zero, .zero, .left, .left⟩,
  ⟨4, .one, .zero, .left, .left⟩,
  ⟨0, .zero, .blank, .stay, .left⟩,
  ⟨0, .one, .blank, .stay, .stay⟩,
  ⟨2, .one, .zero, .stay, .stay⟩,
  ⟨2, .one, .zero, .left, .right⟩,
  ⟨1, .blank, .one, .stay, .stay⟩,
  ⟨1, .zero, .blank, .right, .right⟩,
  ⟨3, .blank, .zero, .left, .stay⟩,
  ⟨1, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .right, .left⟩,
  ⟨3, .blank, .one, .left, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
