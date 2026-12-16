import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨4, .blank, .blank, .left, .right⟩,
  ⟨0, .zero, .blank, .stay, .stay⟩,
  ⟨0, .one, .one, .right, .right⟩,
  ⟨1, .one, .zero, .stay, .stay⟩,
  ⟨1, .blank, .zero, .stay, .stay⟩,
  ⟨2, .zero, .zero, .stay, .stay⟩,
  ⟨3, .zero, .blank, .stay, .stay⟩,
  ⟨0, .blank, .one, .right, .stay⟩,
  ⟨0, .zero, .one, .left, .left⟩,
  ⟨2, .one, .blank, .right, .right⟩,
  ⟨4, .blank, .zero, .stay, .left⟩,
  ⟨3, .blank, .blank, .left, .left⟩,
  ⟨2, .one, .zero, .right, .stay⟩,
  ⟨1, .one, .one, .stay, .right⟩,
  ⟨0, .one, .one, .stay, .stay⟩,
  ⟨3, .one, .one, .left, .stay⟩,
  ⟨3, .one, .one, .right, .stay⟩,
  ⟨4, .zero, .zero, .left, .right⟩,
  ⟨1, .blank, .blank, .stay, .stay⟩,
  ⟨1, .one, .blank, .stay, .stay⟩,
  ⟨1, .one, .zero, .left, .stay⟩,
  ⟨0, .blank, .blank, .left, .stay⟩,
  ⟨4, .zero, .zero, .left, .right⟩,
  ⟨2, .zero, .zero, .left, .right⟩,
  ⟨3, .blank, .zero, .left, .right⟩,
  ⟨3, .one, .one, .right, .right⟩,
  ⟨3, .blank, .blank, .right, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
