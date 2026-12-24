import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨3, .blank, .one, .left, .stay⟩,
  ⟨0, .one, .zero, .stay, .stay⟩,
  ⟨0, .one, .one, .stay, .right⟩,
  ⟨0, .zero, .blank, .right, .right⟩,
  ⟨4, .one, .blank, .right, .left⟩,
  ⟨3, .blank, .zero, .stay, .right⟩,
  ⟨2, .zero, .one, .stay, .stay⟩,
  ⟨0, .blank, .zero, .right, .left⟩,
  ⟨1, .zero, .zero, .left, .left⟩,
  ⟨0, .one, .zero, .stay, .right⟩,
  ⟨1, .zero, .blank, .right, .stay⟩,
  ⟨4, .zero, .zero, .stay, .right⟩,
  ⟨4, .blank, .one, .stay, .right⟩,
  ⟨3, .one, .blank, .left, .left⟩,
  ⟨0, .zero, .blank, .left, .stay⟩,
  ⟨3, .one, .zero, .stay, .stay⟩,
  ⟨4, .zero, .zero, .left, .right⟩,
  ⟨4, .one, .zero, .stay, .left⟩,
  ⟨1, .blank, .zero, .stay, .stay⟩,
  ⟨0, .zero, .blank, .left, .left⟩,
  ⟨1, .zero, .blank, .stay, .right⟩,
  ⟨0, .zero, .zero, .stay, .stay⟩,
  ⟨1, .blank, .blank, .left, .stay⟩,
  ⟨4, .zero, .blank, .stay, .right⟩,
  ⟨2, .zero, .one, .stay, .left⟩,
  ⟨0, .blank, .zero, .stay, .left⟩,
  ⟨1, .zero, .blank, .left, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
