import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨1, .blank, .blank, .stay, .stay⟩,
  ⟨4, .zero, .blank, .stay, .right⟩,
  ⟨0, .blank, .one, .right, .stay⟩,
  ⟨3, .blank, .one, .stay, .right⟩,
  ⟨2, .blank, .one, .left, .right⟩,
  ⟨2, .zero, .zero, .stay, .left⟩,
  ⟨3, .zero, .blank, .left, .stay⟩,
  ⟨3, .one, .blank, .left, .stay⟩,
  ⟨4, .zero, .zero, .left, .left⟩,
  ⟨2, .zero, .zero, .left, .left⟩,
  ⟨4, .blank, .one, .right, .right⟩,
  ⟨1, .blank, .one, .right, .left⟩,
  ⟨0, .one, .blank, .stay, .right⟩,
  ⟨0, .zero, .blank, .right, .right⟩,
  ⟨4, .one, .blank, .right, .left⟩,
  ⟨4, .zero, .blank, .stay, .stay⟩,
  ⟨0, .zero, .one, .left, .right⟩,
  ⟨1, .zero, .blank, .right, .right⟩,
  ⟨2, .one, .blank, .stay, .right⟩,
  ⟨2, .one, .one, .right, .left⟩,
  ⟨4, .one, .blank, .left, .stay⟩,
  ⟨4, .one, .one, .right, .left⟩,
  ⟨1, .one, .blank, .right, .stay⟩,
  ⟨0, .blank, .one, .left, .left⟩,
  ⟨2, .blank, .blank, .left, .right⟩,
  ⟨3, .zero, .zero, .stay, .right⟩,
  ⟨4, .zero, .zero, .left, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
