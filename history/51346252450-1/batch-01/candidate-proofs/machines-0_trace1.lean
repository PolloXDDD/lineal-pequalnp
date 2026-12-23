import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨0, .one, .blank, .left, .left⟩,
  ⟨4, .zero, .zero, .left, .right⟩,
  ⟨2, .zero, .zero, .left, .right⟩,
  ⟨1, .one, .one, .left, .stay⟩,
  ⟨4, .zero, .blank, .right, .left⟩,
  ⟨4, .zero, .blank, .left, .left⟩,
  ⟨2, .one, .zero, .left, .stay⟩,
  ⟨4, .one, .zero, .right, .right⟩,
  ⟨3, .zero, .blank, .stay, .stay⟩,
  ⟨4, .blank, .blank, .stay, .stay⟩,
  ⟨2, .blank, .blank, .left, .stay⟩,
  ⟨2, .zero, .zero, .stay, .stay⟩,
  ⟨2, .blank, .zero, .stay, .right⟩,
  ⟨3, .zero, .blank, .left, .left⟩,
  ⟨3, .zero, .one, .right, .right⟩,
  ⟨0, .blank, .zero, .right, .right⟩,
  ⟨1, .blank, .one, .stay, .left⟩,
  ⟨3, .zero, .zero, .right, .stay⟩,
  ⟨1, .blank, .blank, .left, .right⟩,
  ⟨1, .blank, .one, .stay, .right⟩,
  ⟨3, .zero, .blank, .right, .left⟩,
  ⟨4, .one, .one, .right, .right⟩,
  ⟨2, .blank, .one, .right, .left⟩,
  ⟨1, .zero, .blank, .left, .right⟩,
  ⟨1, .zero, .one, .stay, .right⟩,
  ⟨4, .zero, .one, .stay, .left⟩,
  ⟨3, .one, .zero, .left, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
