import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨3, .blank, .one, .right, .stay⟩,
  ⟨3, .zero, .one, .left, .left⟩,
  ⟨4, .zero, .blank, .left, .stay⟩,
  ⟨3, .zero, .zero, .right, .stay⟩,
  ⟨2, .one, .blank, .left, .left⟩,
  ⟨2, .blank, .one, .stay, .left⟩,
  ⟨2, .one, .zero, .left, .left⟩,
  ⟨2, .blank, .zero, .right, .stay⟩,
  ⟨0, .zero, .zero, .stay, .stay⟩,
  ⟨3, .one, .blank, .stay, .right⟩,
  ⟨4, .one, .zero, .stay, .right⟩,
  ⟨0, .blank, .zero, .left, .stay⟩,
  ⟨4, .zero, .blank, .stay, .left⟩,
  ⟨3, .zero, .blank, .left, .right⟩,
  ⟨1, .one, .blank, .right, .right⟩,
  ⟨1, .one, .blank, .left, .right⟩,
  ⟨4, .one, .blank, .left, .left⟩,
  ⟨3, .zero, .zero, .right, .stay⟩,
  ⟨0, .blank, .one, .right, .left⟩,
  ⟨0, .blank, .one, .left, .stay⟩,
  ⟨2, .zero, .one, .left, .stay⟩,
  ⟨3, .one, .one, .stay, .left⟩,
  ⟨0, .one, .zero, .left, .left⟩,
  ⟨0, .one, .one, .stay, .left⟩,
  ⟨0, .one, .zero, .left, .left⟩,
  ⟨3, .one, .one, .left, .stay⟩,
  ⟨2, .zero, .blank, .right, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
