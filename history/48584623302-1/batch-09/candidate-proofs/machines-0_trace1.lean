import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨0, .blank, .blank, .right, .right⟩,
  ⟨4, .blank, .zero, .stay, .right⟩,
  ⟨4, .blank, .zero, .left, .stay⟩,
  ⟨3, .zero, .one, .right, .stay⟩,
  ⟨0, .blank, .one, .stay, .right⟩,
  ⟨0, .one, .blank, .right, .right⟩,
  ⟨2, .one, .zero, .right, .left⟩,
  ⟨4, .blank, .zero, .right, .left⟩,
  ⟨4, .one, .blank, .stay, .stay⟩,
  ⟨0, .blank, .one, .stay, .stay⟩,
  ⟨3, .zero, .zero, .right, .right⟩,
  ⟨3, .one, .zero, .right, .stay⟩,
  ⟨2, .blank, .blank, .left, .left⟩,
  ⟨1, .blank, .zero, .right, .left⟩,
  ⟨4, .blank, .blank, .stay, .right⟩,
  ⟨1, .one, .one, .right, .left⟩,
  ⟨3, .zero, .blank, .stay, .right⟩,
  ⟨0, .zero, .zero, .stay, .stay⟩,
  ⟨0, .blank, .blank, .left, .left⟩,
  ⟨3, .blank, .zero, .stay, .right⟩,
  ⟨0, .blank, .zero, .stay, .right⟩,
  ⟨4, .one, .one, .left, .right⟩,
  ⟨4, .blank, .blank, .right, .left⟩,
  ⟨4, .blank, .blank, .stay, .left⟩,
  ⟨0, .blank, .one, .right, .left⟩,
  ⟨4, .zero, .blank, .right, .stay⟩,
  ⟨1, .blank, .zero, .left, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
