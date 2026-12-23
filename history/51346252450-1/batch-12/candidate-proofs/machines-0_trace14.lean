import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨1, .blank, .one, .right, .stay⟩,
  ⟨4, .zero, .zero, .stay, .left⟩,
  ⟨3, .zero, .one, .left, .right⟩,
  ⟨1, .one, .one, .right, .left⟩,
  ⟨0, .one, .blank, .right, .right⟩,
  ⟨2, .blank, .one, .left, .stay⟩,
  ⟨0, .one, .one, .left, .right⟩,
  ⟨3, .one, .blank, .left, .stay⟩,
  ⟨2, .one, .blank, .stay, .stay⟩,
  ⟨3, .one, .zero, .left, .right⟩,
  ⟨2, .blank, .zero, .left, .left⟩,
  ⟨3, .one, .blank, .left, .right⟩,
  ⟨4, .one, .blank, .left, .right⟩,
  ⟨4, .blank, .zero, .stay, .right⟩,
  ⟨4, .zero, .blank, .right, .left⟩,
  ⟨2, .one, .zero, .left, .stay⟩,
  ⟨1, .blank, .blank, .right, .right⟩,
  ⟨0, .one, .one, .right, .stay⟩,
  ⟨4, .blank, .zero, .right, .left⟩,
  ⟨0, .one, .zero, .stay, .stay⟩,
  ⟨1, .one, .blank, .stay, .stay⟩,
  ⟨4, .zero, .one, .left, .stay⟩,
  ⟨1, .blank, .zero, .left, .stay⟩,
  ⟨2, .one, .blank, .right, .stay⟩,
  ⟨2, .one, .blank, .stay, .left⟩,
  ⟨0, .one, .one, .left, .left⟩,
  ⟨1, .zero, .blank, .stay, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
