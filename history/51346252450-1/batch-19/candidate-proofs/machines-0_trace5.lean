import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨1, .one, .one, .right, .stay⟩,
  ⟨3, .one, .one, .right, .left⟩,
  ⟨0, .zero, .one, .stay, .stay⟩,
  ⟨4, .zero, .zero, .left, .stay⟩,
  ⟨0, .zero, .blank, .left, .left⟩,
  ⟨0, .blank, .blank, .right, .right⟩,
  ⟨3, .one, .blank, .left, .right⟩,
  ⟨1, .blank, .zero, .stay, .left⟩,
  ⟨0, .zero, .zero, .stay, .right⟩,
  ⟨4, .zero, .one, .stay, .stay⟩,
  ⟨4, .blank, .blank, .right, .right⟩,
  ⟨4, .one, .one, .right, .left⟩,
  ⟨3, .zero, .zero, .stay, .stay⟩,
  ⟨0, .zero, .blank, .stay, .stay⟩,
  ⟨1, .zero, .blank, .stay, .left⟩,
  ⟨1, .one, .zero, .right, .right⟩,
  ⟨1, .one, .one, .stay, .right⟩,
  ⟨1, .blank, .blank, .stay, .stay⟩,
  ⟨4, .zero, .one, .left, .left⟩,
  ⟨4, .zero, .blank, .left, .right⟩,
  ⟨0, .zero, .blank, .stay, .right⟩,
  ⟨2, .blank, .blank, .left, .left⟩,
  ⟨1, .one, .zero, .right, .right⟩,
  ⟨2, .zero, .zero, .left, .left⟩,
  ⟨0, .blank, .zero, .stay, .stay⟩,
  ⟨2, .zero, .blank, .left, .stay⟩,
  ⟨2, .one, .one, .right, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
