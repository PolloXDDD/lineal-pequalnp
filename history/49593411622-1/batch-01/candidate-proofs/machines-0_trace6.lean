import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨1, .one, .zero, .stay, .right⟩,
  ⟨4, .one, .blank, .left, .stay⟩,
  ⟨4, .zero, .blank, .left, .left⟩,
  ⟨4, .one, .zero, .left, .left⟩,
  ⟨1, .one, .zero, .right, .right⟩,
  ⟨2, .blank, .zero, .right, .right⟩,
  ⟨1, .one, .zero, .stay, .right⟩,
  ⟨2, .one, .blank, .right, .right⟩,
  ⟨1, .zero, .one, .right, .left⟩,
  ⟨0, .zero, .blank, .stay, .left⟩,
  ⟨3, .blank, .one, .stay, .right⟩,
  ⟨4, .blank, .zero, .stay, .right⟩,
  ⟨2, .one, .one, .right, .stay⟩,
  ⟨4, .blank, .one, .stay, .stay⟩,
  ⟨1, .zero, .zero, .stay, .right⟩,
  ⟨2, .one, .blank, .stay, .right⟩,
  ⟨0, .one, .zero, .left, .right⟩,
  ⟨3, .one, .one, .left, .right⟩,
  ⟨2, .zero, .one, .right, .stay⟩,
  ⟨4, .zero, .zero, .right, .right⟩,
  ⟨0, .blank, .blank, .stay, .stay⟩,
  ⟨3, .blank, .zero, .left, .right⟩,
  ⟨2, .blank, .one, .left, .stay⟩,
  ⟨4, .one, .one, .stay, .right⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨3, .blank, .one, .left, .left⟩,
  ⟨4, .one, .one, .left, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
