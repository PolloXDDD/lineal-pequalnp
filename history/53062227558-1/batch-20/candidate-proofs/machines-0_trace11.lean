import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨0, .one, .blank, .right, .right⟩,
  ⟨3, .one, .blank, .stay, .left⟩,
  ⟨1, .one, .zero, .left, .left⟩,
  ⟨0, .one, .blank, .right, .right⟩,
  ⟨2, .zero, .blank, .left, .stay⟩,
  ⟨2, .one, .one, .stay, .stay⟩,
  ⟨0, .one, .blank, .right, .left⟩,
  ⟨3, .one, .one, .right, .right⟩,
  ⟨3, .zero, .one, .left, .left⟩,
  ⟨3, .zero, .one, .left, .stay⟩,
  ⟨1, .one, .one, .stay, .right⟩,
  ⟨1, .zero, .blank, .stay, .stay⟩,
  ⟨0, .one, .zero, .right, .stay⟩,
  ⟨2, .zero, .zero, .stay, .stay⟩,
  ⟨3, .zero, .zero, .right, .right⟩,
  ⟨3, .one, .zero, .stay, .stay⟩,
  ⟨4, .blank, .blank, .stay, .left⟩,
  ⟨4, .one, .one, .left, .right⟩,
  ⟨4, .one, .zero, .right, .left⟩,
  ⟨0, .blank, .one, .stay, .stay⟩,
  ⟨2, .blank, .one, .left, .left⟩,
  ⟨2, .one, .zero, .stay, .stay⟩,
  ⟨3, .blank, .blank, .left, .left⟩,
  ⟨1, .zero, .zero, .stay, .left⟩,
  ⟨3, .one, .one, .stay, .left⟩,
  ⟨2, .one, .one, .left, .left⟩,
  ⟨4, .blank, .blank, .right, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
