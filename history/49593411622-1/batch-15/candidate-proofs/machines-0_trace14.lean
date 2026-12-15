import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨4, .one, .zero, .right, .right⟩,
  ⟨4, .one, .zero, .left, .left⟩,
  ⟨0, .one, .blank, .right, .stay⟩,
  ⟨2, .one, .blank, .left, .stay⟩,
  ⟨0, .one, .one, .left, .stay⟩,
  ⟨0, .zero, .blank, .left, .left⟩,
  ⟨0, .one, .one, .right, .stay⟩,
  ⟨2, .zero, .zero, .stay, .right⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨4, .blank, .zero, .stay, .right⟩,
  ⟨4, .blank, .zero, .stay, .left⟩,
  ⟨0, .one, .one, .right, .right⟩,
  ⟨2, .blank, .one, .left, .right⟩,
  ⟨3, .zero, .zero, .stay, .right⟩,
  ⟨3, .zero, .one, .right, .left⟩,
  ⟨1, .one, .zero, .right, .stay⟩,
  ⟨2, .zero, .one, .left, .stay⟩,
  ⟨4, .blank, .zero, .left, .right⟩,
  ⟨1, .one, .blank, .stay, .stay⟩,
  ⟨1, .blank, .one, .left, .right⟩,
  ⟨4, .blank, .zero, .left, .left⟩,
  ⟨4, .one, .blank, .left, .right⟩,
  ⟨2, .blank, .one, .stay, .left⟩,
  ⟨1, .blank, .one, .right, .right⟩,
  ⟨3, .one, .blank, .right, .stay⟩,
  ⟨1, .one, .blank, .stay, .right⟩,
  ⟨3, .blank, .blank, .stay, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
