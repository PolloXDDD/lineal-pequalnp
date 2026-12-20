import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨0, .zero, .one, .right, .right⟩,
  ⟨0, .one, .zero, .left, .stay⟩,
  ⟨4, .zero, .blank, .right, .stay⟩,
  ⟨2, .zero, .blank, .stay, .right⟩,
  ⟨4, .zero, .one, .left, .right⟩,
  ⟨3, .one, .one, .stay, .right⟩,
  ⟨4, .blank, .one, .stay, .left⟩,
  ⟨3, .blank, .one, .left, .left⟩,
  ⟨3, .zero, .blank, .stay, .right⟩,
  ⟨0, .one, .blank, .left, .stay⟩,
  ⟨0, .blank, .zero, .left, .stay⟩,
  ⟨3, .zero, .blank, .left, .right⟩,
  ⟨3, .zero, .blank, .left, .right⟩,
  ⟨3, .blank, .zero, .left, .left⟩,
  ⟨0, .zero, .blank, .left, .left⟩,
  ⟨4, .blank, .one, .right, .right⟩,
  ⟨3, .one, .blank, .stay, .stay⟩,
  ⟨0, .one, .zero, .stay, .right⟩,
  ⟨1, .one, .blank, .left, .stay⟩,
  ⟨2, .zero, .blank, .right, .right⟩,
  ⟨0, .one, .blank, .left, .right⟩,
  ⟨1, .one, .one, .right, .stay⟩,
  ⟨0, .one, .one, .stay, .right⟩,
  ⟨4, .zero, .blank, .right, .right⟩,
  ⟨0, .blank, .zero, .left, .left⟩,
  ⟨2, .blank, .blank, .right, .right⟩,
  ⟨3, .blank, .one, .stay, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
