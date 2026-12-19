import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨3, .one, .zero, .stay, .stay⟩,
  ⟨4, .zero, .one, .stay, .right⟩,
  ⟨3, .one, .one, .left, .right⟩,
  ⟨0, .blank, .one, .right, .stay⟩,
  ⟨2, .blank, .blank, .right, .stay⟩,
  ⟨3, .one, .one, .left, .right⟩,
  ⟨4, .blank, .blank, .stay, .left⟩,
  ⟨1, .blank, .one, .stay, .left⟩,
  ⟨1, .blank, .blank, .stay, .stay⟩,
  ⟨3, .blank, .one, .stay, .right⟩,
  ⟨4, .blank, .blank, .right, .right⟩,
  ⟨0, .one, .zero, .left, .right⟩,
  ⟨2, .blank, .one, .left, .stay⟩,
  ⟨2, .blank, .zero, .stay, .left⟩,
  ⟨1, .one, .one, .left, .right⟩,
  ⟨0, .blank, .blank, .right, .stay⟩,
  ⟨3, .zero, .one, .left, .left⟩,
  ⟨0, .zero, .blank, .left, .stay⟩,
  ⟨0, .one, .zero, .stay, .left⟩,
  ⟨3, .zero, .zero, .stay, .right⟩,
  ⟨1, .zero, .zero, .stay, .left⟩,
  ⟨3, .blank, .blank, .stay, .stay⟩,
  ⟨1, .blank, .blank, .left, .right⟩,
  ⟨0, .blank, .one, .stay, .stay⟩,
  ⟨2, .zero, .blank, .stay, .stay⟩,
  ⟨1, .zero, .one, .right, .stay⟩,
  ⟨4, .blank, .one, .stay, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
