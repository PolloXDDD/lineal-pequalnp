import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨4, .blank, .one, .left, .right⟩,
  ⟨0, .zero, .blank, .stay, .stay⟩,
  ⟨0, .one, .blank, .stay, .stay⟩,
  ⟨0, .blank, .blank, .left, .stay⟩,
  ⟨0, .one, .one, .stay, .left⟩,
  ⟨0, .blank, .one, .left, .left⟩,
  ⟨1, .zero, .blank, .left, .right⟩,
  ⟨4, .one, .one, .right, .right⟩,
  ⟨1, .one, .zero, .right, .left⟩,
  ⟨1, .blank, .zero, .left, .right⟩,
  ⟨0, .one, .blank, .stay, .right⟩,
  ⟨4, .blank, .blank, .stay, .right⟩,
  ⟨4, .one, .blank, .stay, .right⟩,
  ⟨0, .blank, .zero, .right, .right⟩,
  ⟨2, .one, .blank, .right, .left⟩,
  ⟨0, .zero, .blank, .stay, .stay⟩,
  ⟨2, .blank, .zero, .stay, .right⟩,
  ⟨3, .one, .one, .left, .right⟩,
  ⟨4, .zero, .one, .stay, .stay⟩,
  ⟨0, .zero, .zero, .right, .stay⟩,
  ⟨3, .zero, .one, .left, .stay⟩,
  ⟨1, .blank, .one, .stay, .stay⟩,
  ⟨0, .zero, .one, .left, .left⟩,
  ⟨3, .one, .one, .left, .stay⟩,
  ⟨3, .zero, .one, .stay, .left⟩,
  ⟨4, .zero, .one, .left, .stay⟩,
  ⟨1, .one, .blank, .left, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
