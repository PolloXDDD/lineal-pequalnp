import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨4, .one, .blank, .right, .right⟩,
  ⟨1, .blank, .blank, .stay, .stay⟩,
  ⟨0, .blank, .one, .right, .right⟩,
  ⟨0, .one, .zero, .stay, .right⟩,
  ⟨3, .blank, .blank, .stay, .right⟩,
  ⟨2, .blank, .one, .right, .left⟩,
  ⟨3, .blank, .blank, .left, .stay⟩,
  ⟨2, .zero, .one, .left, .stay⟩,
  ⟨3, .one, .one, .stay, .stay⟩,
  ⟨2, .one, .one, .right, .stay⟩,
  ⟨3, .zero, .blank, .left, .right⟩,
  ⟨0, .blank, .blank, .left, .right⟩,
  ⟨3, .zero, .blank, .left, .stay⟩,
  ⟨4, .blank, .one, .right, .left⟩,
  ⟨0, .zero, .one, .right, .stay⟩,
  ⟨1, .blank, .zero, .left, .right⟩,
  ⟨1, .zero, .one, .stay, .left⟩,
  ⟨2, .one, .blank, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .stay⟩,
  ⟨2, .one, .blank, .stay, .stay⟩,
  ⟨2, .blank, .zero, .stay, .right⟩,
  ⟨3, .one, .blank, .right, .stay⟩,
  ⟨4, .one, .blank, .stay, .right⟩,
  ⟨0, .zero, .one, .right, .right⟩,
  ⟨4, .zero, .one, .left, .left⟩,
  ⟨2, .blank, .one, .left, .right⟩,
  ⟨0, .one, .one, .right, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
