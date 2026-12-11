import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨2, .zero, .blank, .right, .right⟩,
  ⟨2, .one, .one, .left, .left⟩,
  ⟨0, .blank, .blank, .right, .right⟩,
  ⟨0, .one, .one, .left, .stay⟩,
  ⟨3, .one, .blank, .stay, .stay⟩,
  ⟨3, .zero, .blank, .right, .left⟩,
  ⟨3, .one, .blank, .right, .left⟩,
  ⟨0, .one, .blank, .left, .right⟩,
  ⟨4, .one, .zero, .stay, .right⟩,
  ⟨4, .one, .zero, .left, .stay⟩,
  ⟨2, .blank, .blank, .right, .left⟩,
  ⟨2, .one, .one, .right, .left⟩,
  ⟨2, .zero, .blank, .right, .right⟩,
  ⟨0, .blank, .blank, .right, .right⟩,
  ⟨0, .zero, .one, .stay, .left⟩,
  ⟨4, .blank, .blank, .left, .left⟩,
  ⟨2, .blank, .zero, .stay, .right⟩,
  ⟨2, .one, .blank, .stay, .right⟩,
  ⟨1, .zero, .one, .stay, .stay⟩,
  ⟨0, .one, .one, .left, .right⟩,
  ⟨2, .zero, .zero, .stay, .left⟩,
  ⟨3, .zero, .blank, .left, .right⟩,
  ⟨4, .blank, .zero, .left, .stay⟩,
  ⟨0, .one, .one, .stay, .left⟩,
  ⟨0, .one, .one, .right, .stay⟩,
  ⟨3, .blank, .blank, .left, .stay⟩,
  ⟨2, .blank, .zero, .stay, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
