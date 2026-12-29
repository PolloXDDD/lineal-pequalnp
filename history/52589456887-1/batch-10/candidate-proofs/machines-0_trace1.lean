import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨1, .blank, .blank, .right, .left⟩,
  ⟨0, .one, .blank, .left, .right⟩,
  ⟨3, .blank, .zero, .stay, .right⟩,
  ⟨2, .one, .blank, .stay, .right⟩,
  ⟨1, .zero, .one, .stay, .stay⟩,
  ⟨2, .blank, .one, .right, .right⟩,
  ⟨1, .zero, .one, .stay, .stay⟩,
  ⟨0, .zero, .zero, .right, .left⟩,
  ⟨0, .blank, .blank, .left, .right⟩,
  ⟨0, .one, .zero, .left, .stay⟩,
  ⟨0, .blank, .zero, .left, .stay⟩,
  ⟨1, .zero, .blank, .stay, .right⟩,
  ⟨0, .one, .zero, .stay, .left⟩,
  ⟨3, .zero, .one, .right, .left⟩,
  ⟨4, .zero, .zero, .left, .left⟩,
  ⟨0, .one, .blank, .stay, .right⟩,
  ⟨4, .blank, .zero, .stay, .stay⟩,
  ⟨3, .zero, .one, .right, .left⟩,
  ⟨2, .one, .one, .right, .left⟩,
  ⟨4, .zero, .one, .stay, .left⟩,
  ⟨1, .one, .one, .right, .left⟩,
  ⟨4, .one, .zero, .right, .right⟩,
  ⟨4, .one, .zero, .stay, .stay⟩,
  ⟨0, .zero, .zero, .right, .stay⟩,
  ⟨0, .blank, .blank, .stay, .left⟩,
  ⟨3, .blank, .zero, .stay, .left⟩,
  ⟨4, .zero, .blank, .right, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
