import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨2, .blank, .blank, .right, .left⟩,
  ⟨3, .one, .one, .left, .right⟩,
  ⟨3, .zero, .one, .stay, .left⟩,
  ⟨2, .zero, .one, .right, .left⟩,
  ⟨0, .blank, .blank, .right, .left⟩,
  ⟨4, .one, .one, .stay, .right⟩,
  ⟨4, .zero, .one, .right, .right⟩,
  ⟨1, .blank, .blank, .left, .stay⟩,
  ⟨4, .one, .blank, .stay, .left⟩,
  ⟨3, .blank, .zero, .right, .right⟩,
  ⟨1, .zero, .zero, .left, .left⟩,
  ⟨3, .blank, .zero, .stay, .left⟩,
  ⟨0, .one, .one, .stay, .left⟩,
  ⟨1, .blank, .zero, .right, .left⟩,
  ⟨4, .zero, .one, .stay, .stay⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨3, .blank, .zero, .left, .stay⟩,
  ⟨1, .blank, .zero, .right, .right⟩,
  ⟨4, .one, .blank, .right, .left⟩,
  ⟨2, .zero, .zero, .left, .stay⟩,
  ⟨3, .blank, .blank, .stay, .right⟩,
  ⟨4, .zero, .zero, .right, .left⟩,
  ⟨0, .zero, .zero, .left, .right⟩,
  ⟨3, .zero, .blank, .stay, .stay⟩,
  ⟨4, .blank, .zero, .left, .left⟩,
  ⟨0, .one, .one, .right, .stay⟩,
  ⟨0, .zero, .one, .left, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
