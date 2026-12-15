import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨4, .zero, .one, .stay, .right⟩,
  ⟨0, .one, .blank, .left, .right⟩,
  ⟨4, .zero, .zero, .stay, .left⟩,
  ⟨1, .one, .zero, .right, .left⟩,
  ⟨3, .blank, .one, .left, .left⟩,
  ⟨4, .blank, .zero, .right, .right⟩,
  ⟨4, .one, .blank, .stay, .right⟩,
  ⟨0, .zero, .blank, .right, .left⟩,
  ⟨4, .one, .one, .left, .right⟩,
  ⟨4, .blank, .blank, .left, .left⟩,
  ⟨2, .blank, .blank, .left, .stay⟩,
  ⟨1, .zero, .one, .stay, .right⟩,
  ⟨1, .zero, .zero, .right, .stay⟩,
  ⟨0, .zero, .one, .stay, .left⟩,
  ⟨2, .one, .one, .left, .right⟩,
  ⟨1, .zero, .zero, .right, .stay⟩,
  ⟨3, .blank, .one, .stay, .left⟩,
  ⟨4, .blank, .blank, .stay, .stay⟩,
  ⟨4, .blank, .one, .stay, .stay⟩,
  ⟨4, .zero, .blank, .stay, .right⟩,
  ⟨4, .one, .blank, .left, .left⟩,
  ⟨1, .blank, .blank, .left, .right⟩,
  ⟨0, .blank, .one, .right, .stay⟩,
  ⟨3, .one, .one, .left, .right⟩,
  ⟨1, .one, .one, .right, .left⟩,
  ⟨4, .zero, .blank, .left, .left⟩,
  ⟨0, .one, .blank, .left, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
