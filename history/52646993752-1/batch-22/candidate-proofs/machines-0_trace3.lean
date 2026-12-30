import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨4, .one, .one, .stay, .left⟩,
  ⟨2, .blank, .zero, .right, .right⟩,
  ⟨3, .zero, .one, .stay, .left⟩,
  ⟨2, .zero, .zero, .left, .left⟩,
  ⟨2, .zero, .zero, .stay, .right⟩,
  ⟨0, .zero, .one, .right, .left⟩,
  ⟨4, .zero, .zero, .left, .right⟩,
  ⟨1, .blank, .blank, .stay, .stay⟩,
  ⟨2, .blank, .blank, .stay, .right⟩,
  ⟨0, .zero, .zero, .left, .stay⟩,
  ⟨2, .blank, .zero, .stay, .right⟩,
  ⟨1, .one, .zero, .right, .right⟩,
  ⟨1, .zero, .one, .left, .stay⟩,
  ⟨2, .zero, .one, .left, .left⟩,
  ⟨0, .blank, .blank, .left, .right⟩,
  ⟨3, .blank, .one, .stay, .right⟩,
  ⟨3, .zero, .blank, .right, .right⟩,
  ⟨0, .blank, .one, .right, .right⟩,
  ⟨4, .blank, .one, .right, .left⟩,
  ⟨4, .blank, .zero, .left, .stay⟩,
  ⟨2, .zero, .zero, .stay, .left⟩,
  ⟨1, .blank, .zero, .right, .left⟩,
  ⟨4, .one, .one, .left, .right⟩,
  ⟨2, .one, .zero, .left, .stay⟩,
  ⟨2, .zero, .one, .left, .left⟩,
  ⟨3, .blank, .zero, .stay, .stay⟩,
  ⟨1, .zero, .blank, .stay, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
