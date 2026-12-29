import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨3, .one, .blank, .left, .left⟩,
  ⟨4, .blank, .blank, .left, .stay⟩,
  ⟨1, .blank, .blank, .stay, .right⟩,
  ⟨1, .blank, .one, .stay, .left⟩,
  ⟨3, .one, .one, .stay, .right⟩,
  ⟨4, .zero, .zero, .left, .left⟩,
  ⟨0, .one, .one, .right, .right⟩,
  ⟨3, .zero, .one, .right, .right⟩,
  ⟨4, .one, .one, .stay, .left⟩,
  ⟨4, .one, .one, .right, .right⟩,
  ⟨3, .blank, .zero, .left, .stay⟩,
  ⟨2, .one, .zero, .left, .left⟩,
  ⟨0, .blank, .zero, .left, .stay⟩,
  ⟨0, .blank, .zero, .left, .stay⟩,
  ⟨0, .one, .one, .left, .left⟩,
  ⟨0, .blank, .blank, .right, .left⟩,
  ⟨1, .zero, .one, .stay, .left⟩,
  ⟨4, .blank, .blank, .stay, .right⟩,
  ⟨0, .zero, .blank, .stay, .stay⟩,
  ⟨2, .zero, .one, .left, .stay⟩,
  ⟨1, .one, .blank, .stay, .stay⟩,
  ⟨2, .zero, .zero, .stay, .stay⟩,
  ⟨3, .zero, .blank, .stay, .right⟩,
  ⟨4, .one, .zero, .left, .left⟩,
  ⟨2, .blank, .zero, .left, .stay⟩,
  ⟨3, .one, .one, .left, .stay⟩,
  ⟨0, .one, .one, .left, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
