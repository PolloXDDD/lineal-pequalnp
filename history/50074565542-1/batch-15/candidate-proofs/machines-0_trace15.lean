import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨2, .blank, .zero, .left, .stay⟩,
  ⟨1, .blank, .blank, .right, .stay⟩,
  ⟨2, .zero, .zero, .left, .right⟩,
  ⟨2, .blank, .blank, .right, .left⟩,
  ⟨4, .one, .blank, .stay, .left⟩,
  ⟨4, .zero, .one, .left, .right⟩,
  ⟨4, .one, .one, .stay, .right⟩,
  ⟨1, .zero, .blank, .stay, .right⟩,
  ⟨4, .zero, .one, .stay, .right⟩,
  ⟨4, .one, .zero, .left, .stay⟩,
  ⟨1, .blank, .zero, .stay, .left⟩,
  ⟨3, .one, .zero, .right, .stay⟩,
  ⟨2, .one, .blank, .left, .right⟩,
  ⟨4, .zero, .one, .right, .stay⟩,
  ⟨3, .one, .one, .left, .left⟩,
  ⟨0, .zero, .blank, .right, .right⟩,
  ⟨2, .one, .one, .right, .right⟩,
  ⟨0, .zero, .zero, .left, .right⟩,
  ⟨4, .zero, .zero, .right, .right⟩,
  ⟨2, .one, .zero, .right, .stay⟩,
  ⟨4, .blank, .one, .left, .left⟩,
  ⟨3, .one, .one, .left, .stay⟩,
  ⟨3, .one, .one, .right, .stay⟩,
  ⟨0, .blank, .one, .left, .left⟩,
  ⟨1, .blank, .one, .left, .left⟩,
  ⟨0, .blank, .zero, .right, .left⟩,
  ⟨0, .zero, .blank, .left, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
