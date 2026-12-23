import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨3, .blank, .one, .stay, .stay⟩,
  ⟨2, .one, .blank, .stay, .right⟩,
  ⟨4, .zero, .one, .stay, .right⟩,
  ⟨4, .zero, .blank, .left, .right⟩,
  ⟨1, .one, .one, .left, .right⟩,
  ⟨0, .one, .blank, .stay, .right⟩,
  ⟨0, .zero, .blank, .stay, .left⟩,
  ⟨4, .one, .blank, .right, .right⟩,
  ⟨0, .one, .zero, .left, .stay⟩,
  ⟨4, .one, .one, .left, .stay⟩,
  ⟨1, .one, .blank, .right, .stay⟩,
  ⟨2, .blank, .zero, .right, .right⟩,
  ⟨2, .blank, .blank, .stay, .stay⟩,
  ⟨0, .zero, .one, .right, .left⟩,
  ⟨0, .blank, .blank, .stay, .right⟩,
  ⟨3, .zero, .blank, .left, .left⟩,
  ⟨3, .one, .blank, .stay, .right⟩,
  ⟨3, .blank, .zero, .right, .right⟩,
  ⟨4, .blank, .one, .right, .left⟩,
  ⟨0, .one, .one, .left, .stay⟩,
  ⟨0, .blank, .one, .right, .right⟩,
  ⟨2, .zero, .blank, .left, .stay⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .blank, .one, .right, .stay⟩,
  ⟨2, .blank, .blank, .left, .stay⟩,
  ⟨3, .one, .zero, .right, .left⟩,
  ⟨3, .one, .one, .stay, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
