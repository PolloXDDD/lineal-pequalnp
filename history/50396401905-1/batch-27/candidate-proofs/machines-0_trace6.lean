import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨2, .zero, .one, .right, .stay⟩,
  ⟨1, .blank, .one, .right, .right⟩,
  ⟨2, .one, .zero, .right, .stay⟩,
  ⟨2, .blank, .blank, .left, .right⟩,
  ⟨1, .one, .blank, .right, .stay⟩,
  ⟨2, .blank, .zero, .left, .left⟩,
  ⟨3, .blank, .zero, .left, .left⟩,
  ⟨3, .one, .blank, .stay, .stay⟩,
  ⟨4, .one, .blank, .left, .right⟩,
  ⟨4, .blank, .zero, .left, .stay⟩,
  ⟨0, .blank, .blank, .stay, .right⟩,
  ⟨4, .zero, .zero, .right, .right⟩,
  ⟨4, .blank, .one, .right, .left⟩,
  ⟨0, .zero, .blank, .right, .left⟩,
  ⟨3, .blank, .blank, .stay, .stay⟩,
  ⟨3, .zero, .blank, .right, .left⟩,
  ⟨0, .zero, .zero, .left, .stay⟩,
  ⟨0, .blank, .one, .left, .right⟩,
  ⟨3, .zero, .blank, .left, .stay⟩,
  ⟨2, .one, .zero, .right, .stay⟩,
  ⟨2, .one, .zero, .left, .stay⟩,
  ⟨2, .one, .zero, .left, .right⟩,
  ⟨4, .one, .one, .right, .right⟩,
  ⟨3, .zero, .blank, .stay, .stay⟩,
  ⟨3, .blank, .blank, .stay, .stay⟩,
  ⟨2, .one, .one, .stay, .left⟩,
  ⟨1, .one, .blank, .stay, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
