import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨3, .blank, .zero, .left, .right⟩,
  ⟨2, .zero, .one, .stay, .right⟩,
  ⟨2, .zero, .blank, .left, .left⟩,
  ⟨0, .one, .blank, .stay, .left⟩,
  ⟨2, .blank, .zero, .stay, .right⟩,
  ⟨2, .blank, .zero, .right, .left⟩,
  ⟨0, .zero, .one, .left, .stay⟩,
  ⟨4, .blank, .one, .left, .right⟩,
  ⟨0, .zero, .one, .stay, .left⟩,
  ⟨0, .one, .zero, .stay, .stay⟩,
  ⟨3, .zero, .zero, .left, .left⟩,
  ⟨2, .one, .zero, .right, .left⟩,
  ⟨3, .one, .blank, .stay, .left⟩,
  ⟨3, .blank, .blank, .left, .stay⟩,
  ⟨4, .blank, .blank, .left, .stay⟩,
  ⟨4, .zero, .one, .right, .right⟩,
  ⟨2, .blank, .one, .right, .right⟩,
  ⟨4, .blank, .blank, .right, .stay⟩,
  ⟨3, .one, .one, .right, .right⟩,
  ⟨1, .blank, .blank, .stay, .right⟩,
  ⟨2, .blank, .one, .right, .left⟩,
  ⟨3, .zero, .one, .left, .stay⟩,
  ⟨1, .zero, .blank, .right, .stay⟩,
  ⟨2, .zero, .blank, .right, .stay⟩,
  ⟨4, .one, .blank, .right, .stay⟩,
  ⟨1, .zero, .blank, .left, .right⟩,
  ⟨3, .blank, .zero, .right, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
