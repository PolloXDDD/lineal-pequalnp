import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨4, .blank, .blank, .left, .right⟩,
  ⟨2, .zero, .blank, .left, .right⟩,
  ⟨3, .blank, .one, .stay, .left⟩,
  ⟨3, .one, .one, .right, .stay⟩,
  ⟨0, .blank, .zero, .stay, .right⟩,
  ⟨3, .zero, .zero, .stay, .right⟩,
  ⟨4, .one, .zero, .right, .left⟩,
  ⟨2, .zero, .zero, .right, .right⟩,
  ⟨4, .one, .one, .left, .left⟩,
  ⟨2, .zero, .zero, .left, .left⟩,
  ⟨3, .blank, .one, .left, .right⟩,
  ⟨2, .zero, .one, .right, .stay⟩,
  ⟨1, .zero, .zero, .right, .left⟩,
  ⟨4, .blank, .one, .stay, .left⟩,
  ⟨4, .zero, .blank, .left, .stay⟩,
  ⟨4, .zero, .one, .stay, .right⟩,
  ⟨4, .blank, .blank, .right, .right⟩,
  ⟨3, .zero, .blank, .stay, .left⟩,
  ⟨3, .blank, .zero, .left, .left⟩,
  ⟨0, .blank, .blank, .left, .left⟩,
  ⟨2, .zero, .zero, .left, .stay⟩,
  ⟨0, .zero, .one, .right, .right⟩,
  ⟨3, .zero, .blank, .stay, .right⟩,
  ⟨3, .blank, .zero, .stay, .stay⟩,
  ⟨2, .blank, .blank, .left, .left⟩,
  ⟨1, .blank, .blank, .stay, .stay⟩,
  ⟨2, .one, .blank, .left, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
