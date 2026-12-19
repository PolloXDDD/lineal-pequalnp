import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨0, .zero, .zero, .stay, .left⟩,
  ⟨1, .zero, .blank, .stay, .right⟩,
  ⟨0, .blank, .zero, .right, .stay⟩,
  ⟨2, .zero, .one, .stay, .right⟩,
  ⟨3, .blank, .zero, .right, .right⟩,
  ⟨2, .zero, .zero, .right, .stay⟩,
  ⟨0, .blank, .zero, .left, .stay⟩,
  ⟨3, .one, .blank, .stay, .stay⟩,
  ⟨4, .one, .zero, .left, .stay⟩,
  ⟨4, .blank, .zero, .left, .right⟩,
  ⟨1, .blank, .one, .right, .right⟩,
  ⟨2, .zero, .zero, .right, .left⟩,
  ⟨5, .zero, .blank, .right, .left⟩,
  ⟨3, .blank, .one, .stay, .left⟩,
  ⟨2, .zero, .zero, .stay, .right⟩,
  ⟨4, .zero, .blank, .left, .right⟩,
  ⟨2, .one, .one, .right, .stay⟩,
  ⟨1, .blank, .one, .left, .stay⟩,
  ⟨3, .blank, .zero, .left, .left⟩,
  ⟨3, .blank, .one, .left, .left⟩,
  ⟨0, .zero, .blank, .right, .left⟩,
  ⟨1, .one, .zero, .stay, .stay⟩,
  ⟨0, .blank, .zero, .left, .stay⟩,
  ⟨0, .zero, .blank, .stay, .stay⟩,
  ⟨0, .one, .zero, .right, .left⟩,
  ⟨3, .zero, .blank, .right, .stay⟩,
  ⟨1, .zero, .blank, .right, .right⟩,
  ⟨1, .one, .blank, .stay, .left⟩,
  ⟨2, .blank, .zero, .right, .stay⟩,
  ⟨0, .zero, .one, .right, .stay⟩,
  ⟨2, .zero, .zero, .left, .left⟩,
  ⟨3, .zero, .one, .stay, .left⟩,
  ⟨0, .zero, .blank, .right, .left⟩,
  ⟨3, .blank, .one, .right, .right⟩,
  ⟨0, .one, .blank, .stay, .stay⟩,
  ⟨2, .one, .blank, .left, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
