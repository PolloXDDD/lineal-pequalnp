import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨1, .blank, .blank, .right, .stay⟩,
  ⟨3, .blank, .zero, .right, .stay⟩,
  ⟨1, .blank, .blank, .right, .left⟩,
  ⟨1, .one, .one, .left, .stay⟩,
  ⟨0, .zero, .blank, .stay, .right⟩,
  ⟨4, .zero, .blank, .right, .right⟩,
  ⟨0, .one, .zero, .left, .stay⟩,
  ⟨2, .blank, .zero, .stay, .right⟩,
  ⟨1, .one, .blank, .stay, .right⟩,
  ⟨4, .zero, .one, .right, .right⟩,
  ⟨1, .zero, .blank, .stay, .stay⟩,
  ⟨3, .zero, .blank, .left, .stay⟩,
  ⟨0, .zero, .zero, .right, .left⟩,
  ⟨1, .one, .zero, .left, .stay⟩,
  ⟨4, .one, .one, .right, .stay⟩,
  ⟨3, .zero, .zero, .right, .stay⟩,
  ⟨3, .one, .one, .stay, .left⟩,
  ⟨1, .one, .blank, .right, .stay⟩,
  ⟨4, .blank, .blank, .left, .left⟩,
  ⟨1, .zero, .one, .stay, .left⟩,
  ⟨3, .zero, .blank, .stay, .right⟩,
  ⟨1, .blank, .blank, .left, .stay⟩,
  ⟨0, .zero, .one, .left, .stay⟩,
  ⟨0, .blank, .one, .right, .left⟩,
  ⟨1, .zero, .zero, .stay, .stay⟩,
  ⟨2, .zero, .blank, .stay, .right⟩,
  ⟨0, .zero, .zero, .stay, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
