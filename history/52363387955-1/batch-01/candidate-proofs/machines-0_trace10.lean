import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨4, .blank, .one, .right, .stay⟩,
  ⟨0, .one, .blank, .stay, .stay⟩,
  ⟨4, .one, .blank, .left, .stay⟩,
  ⟨3, .zero, .zero, .left, .right⟩,
  ⟨2, .zero, .blank, .stay, .right⟩,
  ⟨2, .blank, .one, .right, .right⟩,
  ⟨2, .blank, .blank, .stay, .stay⟩,
  ⟨1, .blank, .zero, .stay, .stay⟩,
  ⟨4, .zero, .zero, .left, .stay⟩,
  ⟨3, .one, .one, .stay, .left⟩,
  ⟨4, .blank, .blank, .left, .left⟩,
  ⟨0, .one, .blank, .right, .stay⟩,
  ⟨3, .blank, .one, .left, .left⟩,
  ⟨1, .blank, .one, .stay, .right⟩,
  ⟨0, .blank, .one, .right, .left⟩,
  ⟨2, .zero, .blank, .stay, .right⟩,
  ⟨0, .blank, .zero, .left, .left⟩,
  ⟨2, .one, .zero, .right, .right⟩,
  ⟨3, .blank, .zero, .left, .right⟩,
  ⟨1, .zero, .one, .left, .stay⟩,
  ⟨2, .zero, .zero, .right, .left⟩,
  ⟨4, .one, .zero, .left, .left⟩,
  ⟨3, .blank, .zero, .left, .left⟩,
  ⟨0, .zero, .blank, .left, .left⟩,
  ⟨3, .blank, .one, .stay, .stay⟩,
  ⟨2, .blank, .blank, .stay, .stay⟩,
  ⟨2, .zero, .blank, .right, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
