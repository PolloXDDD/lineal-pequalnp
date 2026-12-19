import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨4, .blank, .blank, .stay, .left⟩,
  ⟨0, .one, .zero, .right, .right⟩,
  ⟨0, .zero, .one, .right, .right⟩,
  ⟨4, .zero, .zero, .right, .right⟩,
  ⟨1, .one, .zero, .left, .stay⟩,
  ⟨4, .zero, .one, .stay, .stay⟩,
  ⟨0, .one, .blank, .left, .stay⟩,
  ⟨1, .zero, .one, .stay, .right⟩,
  ⟨1, .zero, .one, .right, .right⟩,
  ⟨0, .blank, .zero, .left, .stay⟩,
  ⟨3, .one, .one, .right, .stay⟩,
  ⟨0, .zero, .zero, .right, .stay⟩,
  ⟨4, .zero, .blank, .stay, .left⟩,
  ⟨3, .one, .blank, .right, .stay⟩,
  ⟨2, .blank, .blank, .right, .right⟩,
  ⟨3, .zero, .blank, .right, .right⟩,
  ⟨2, .blank, .zero, .right, .right⟩,
  ⟨4, .blank, .blank, .right, .stay⟩,
  ⟨2, .blank, .blank, .left, .stay⟩,
  ⟨3, .zero, .one, .stay, .right⟩,
  ⟨2, .blank, .one, .left, .left⟩,
  ⟨3, .blank, .one, .stay, .left⟩,
  ⟨1, .zero, .one, .right, .right⟩,
  ⟨1, .zero, .blank, .left, .right⟩,
  ⟨2, .zero, .blank, .right, .stay⟩,
  ⟨0, .blank, .zero, .left, .right⟩,
  ⟨3, .one, .zero, .stay, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
