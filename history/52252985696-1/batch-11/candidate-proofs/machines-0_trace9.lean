import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨4, .one, .one, .left, .left⟩,
  ⟨3, .zero, .blank, .right, .stay⟩,
  ⟨0, .one, .blank, .stay, .left⟩,
  ⟨4, .one, .one, .stay, .stay⟩,
  ⟨0, .zero, .one, .left, .right⟩,
  ⟨0, .zero, .blank, .right, .right⟩,
  ⟨1, .blank, .one, .stay, .stay⟩,
  ⟨0, .one, .one, .left, .stay⟩,
  ⟨1, .blank, .zero, .stay, .left⟩,
  ⟨1, .zero, .zero, .left, .left⟩,
  ⟨3, .blank, .zero, .stay, .right⟩,
  ⟨4, .zero, .zero, .stay, .right⟩,
  ⟨1, .one, .zero, .stay, .right⟩,
  ⟨1, .blank, .one, .right, .left⟩,
  ⟨4, .zero, .zero, .left, .right⟩,
  ⟨2, .zero, .one, .stay, .left⟩,
  ⟨2, .blank, .zero, .left, .stay⟩,
  ⟨1, .one, .one, .stay, .stay⟩,
  ⟨0, .blank, .one, .left, .right⟩,
  ⟨0, .blank, .zero, .stay, .stay⟩,
  ⟨1, .blank, .blank, .stay, .stay⟩,
  ⟨1, .one, .blank, .right, .right⟩,
  ⟨3, .one, .zero, .left, .right⟩,
  ⟨4, .blank, .zero, .stay, .stay⟩,
  ⟨0, .one, .blank, .right, .right⟩,
  ⟨0, .zero, .one, .right, .stay⟩,
  ⟨0, .one, .zero, .right, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
