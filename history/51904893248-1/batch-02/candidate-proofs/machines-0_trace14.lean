import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨0, .blank, .one, .right, .left⟩,
  ⟨0, .zero, .zero, .right, .stay⟩,
  ⟨1, .zero, .one, .right, .stay⟩,
  ⟨2, .one, .zero, .right, .left⟩,
  ⟨1, .one, .one, .right, .stay⟩,
  ⟨0, .one, .blank, .right, .right⟩,
  ⟨3, .one, .zero, .stay, .stay⟩,
  ⟨4, .blank, .zero, .right, .right⟩,
  ⟨2, .zero, .one, .left, .left⟩,
  ⟨1, .zero, .zero, .stay, .right⟩,
  ⟨1, .blank, .zero, .right, .stay⟩,
  ⟨2, .blank, .one, .left, .right⟩,
  ⟨2, .zero, .zero, .right, .stay⟩,
  ⟨2, .blank, .zero, .stay, .left⟩,
  ⟨3, .blank, .one, .stay, .right⟩,
  ⟨4, .blank, .blank, .left, .right⟩,
  ⟨2, .zero, .zero, .right, .right⟩,
  ⟨0, .zero, .blank, .left, .stay⟩,
  ⟨2, .one, .one, .stay, .right⟩,
  ⟨4, .blank, .blank, .right, .left⟩,
  ⟨0, .one, .zero, .left, .right⟩,
  ⟨1, .zero, .zero, .left, .stay⟩,
  ⟨3, .blank, .zero, .stay, .left⟩,
  ⟨4, .zero, .one, .stay, .left⟩,
  ⟨2, .blank, .zero, .left, .stay⟩,
  ⟨2, .zero, .zero, .stay, .stay⟩,
  ⟨3, .one, .blank, .right, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
