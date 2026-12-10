import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨0, .one, .zero, .stay, .right⟩,
  ⟨3, .zero, .blank, .right, .stay⟩,
  ⟨4, .one, .one, .left, .stay⟩,
  ⟨2, .one, .blank, .right, .left⟩,
  ⟨1, .zero, .blank, .left, .stay⟩,
  ⟨3, .zero, .zero, .right, .right⟩,
  ⟨0, .one, .zero, .stay, .right⟩,
  ⟨4, .zero, .one, .stay, .stay⟩,
  ⟨1, .blank, .one, .left, .right⟩,
  ⟨3, .one, .blank, .right, .right⟩,
  ⟨2, .one, .zero, .left, .left⟩,
  ⟨2, .blank, .blank, .right, .left⟩,
  ⟨0, .one, .blank, .left, .left⟩,
  ⟨4, .one, .zero, .stay, .right⟩,
  ⟨0, .zero, .one, .stay, .stay⟩,
  ⟨2, .zero, .zero, .left, .right⟩,
  ⟨0, .zero, .zero, .stay, .right⟩,
  ⟨4, .zero, .one, .stay, .right⟩,
  ⟨3, .one, .zero, .stay, .left⟩,
  ⟨3, .zero, .one, .left, .left⟩,
  ⟨2, .zero, .blank, .left, .left⟩,
  ⟨2, .one, .one, .left, .right⟩,
  ⟨1, .blank, .one, .stay, .stay⟩,
  ⟨4, .zero, .zero, .stay, .left⟩,
  ⟨0, .blank, .zero, .right, .left⟩,
  ⟨4, .blank, .zero, .left, .right⟩,
  ⟨2, .blank, .one, .left, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
