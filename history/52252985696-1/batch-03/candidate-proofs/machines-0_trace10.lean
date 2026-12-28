import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨0, .zero, .one, .stay, .right⟩,
  ⟨0, .blank, .zero, .right, .left⟩,
  ⟨4, .one, .zero, .right, .right⟩,
  ⟨4, .zero, .one, .left, .right⟩,
  ⟨3, .blank, .blank, .stay, .left⟩,
  ⟨4, .one, .blank, .left, .right⟩,
  ⟨3, .blank, .blank, .left, .left⟩,
  ⟨4, .blank, .one, .left, .stay⟩,
  ⟨0, .one, .blank, .stay, .stay⟩,
  ⟨1, .blank, .one, .stay, .stay⟩,
  ⟨1, .one, .one, .stay, .right⟩,
  ⟨0, .one, .zero, .left, .left⟩,
  ⟨1, .one, .zero, .left, .left⟩,
  ⟨0, .zero, .one, .right, .left⟩,
  ⟨3, .blank, .one, .stay, .stay⟩,
  ⟨0, .blank, .zero, .right, .left⟩,
  ⟨2, .blank, .one, .stay, .stay⟩,
  ⟨3, .one, .blank, .stay, .left⟩,
  ⟨1, .blank, .zero, .stay, .right⟩,
  ⟨0, .zero, .zero, .left, .right⟩,
  ⟨1, .blank, .blank, .stay, .stay⟩,
  ⟨3, .blank, .one, .stay, .left⟩,
  ⟨0, .one, .blank, .left, .stay⟩,
  ⟨2, .blank, .zero, .right, .right⟩,
  ⟨4, .zero, .one, .right, .left⟩,
  ⟨1, .blank, .blank, .stay, .left⟩,
  ⟨0, .zero, .blank, .right, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
