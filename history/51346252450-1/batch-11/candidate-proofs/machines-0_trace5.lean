import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨3, .one, .zero, .left, .left⟩,
  ⟨3, .one, .zero, .right, .right⟩,
  ⟨3, .one, .zero, .left, .right⟩,
  ⟨0, .one, .blank, .stay, .stay⟩,
  ⟨2, .blank, .zero, .right, .stay⟩,
  ⟨0, .one, .blank, .stay, .left⟩,
  ⟨2, .one, .one, .right, .stay⟩,
  ⟨2, .one, .blank, .stay, .right⟩,
  ⟨4, .zero, .one, .left, .stay⟩,
  ⟨2, .one, .zero, .stay, .right⟩,
  ⟨1, .blank, .zero, .stay, .stay⟩,
  ⟨3, .blank, .zero, .stay, .right⟩,
  ⟨2, .blank, .one, .stay, .left⟩,
  ⟨3, .one, .zero, .left, .stay⟩,
  ⟨4, .blank, .zero, .stay, .right⟩,
  ⟨1, .blank, .zero, .left, .stay⟩,
  ⟨2, .one, .zero, .right, .stay⟩,
  ⟨3, .one, .blank, .right, .left⟩,
  ⟨2, .zero, .blank, .left, .left⟩,
  ⟨3, .blank, .one, .left, .left⟩,
  ⟨3, .blank, .zero, .right, .stay⟩,
  ⟨2, .zero, .one, .left, .left⟩,
  ⟨4, .one, .zero, .left, .left⟩,
  ⟨0, .zero, .one, .left, .stay⟩,
  ⟨2, .blank, .zero, .left, .stay⟩,
  ⟨1, .blank, .one, .left, .left⟩,
  ⟨3, .one, .blank, .stay, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
