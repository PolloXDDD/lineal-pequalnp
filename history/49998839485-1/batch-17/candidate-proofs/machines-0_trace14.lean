import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨3, .blank, .zero, .right, .stay⟩,
  ⟨0, .one, .zero, .stay, .left⟩,
  ⟨2, .zero, .zero, .stay, .right⟩,
  ⟨0, .one, .blank, .stay, .stay⟩,
  ⟨4, .one, .zero, .left, .stay⟩,
  ⟨4, .zero, .blank, .stay, .left⟩,
  ⟨0, .blank, .zero, .right, .right⟩,
  ⟨3, .one, .one, .stay, .left⟩,
  ⟨2, .blank, .zero, .right, .left⟩,
  ⟨0, .one, .blank, .stay, .left⟩,
  ⟨1, .blank, .blank, .right, .right⟩,
  ⟨2, .zero, .zero, .stay, .left⟩,
  ⟨0, .one, .blank, .right, .right⟩,
  ⟨4, .blank, .one, .left, .right⟩,
  ⟨0, .blank, .zero, .left, .left⟩,
  ⟨3, .zero, .one, .stay, .left⟩,
  ⟨4, .zero, .blank, .stay, .stay⟩,
  ⟨1, .one, .one, .right, .right⟩,
  ⟨1, .one, .blank, .stay, .right⟩,
  ⟨0, .one, .zero, .right, .stay⟩,
  ⟨3, .blank, .zero, .left, .stay⟩,
  ⟨2, .zero, .one, .left, .stay⟩,
  ⟨0, .one, .blank, .left, .left⟩,
  ⟨1, .zero, .blank, .right, .stay⟩,
  ⟨2, .zero, .blank, .stay, .stay⟩,
  ⟨2, .one, .zero, .left, .right⟩,
  ⟨1, .one, .blank, .right, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
