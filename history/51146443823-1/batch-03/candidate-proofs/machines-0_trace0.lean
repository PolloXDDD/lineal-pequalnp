import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨1, .zero, .zero, .stay, .right⟩,
  ⟨2, .blank, .one, .right, .left⟩,
  ⟨1, .zero, .blank, .left, .left⟩,
  ⟨4, .zero, .zero, .left, .right⟩,
  ⟨2, .blank, .one, .stay, .right⟩,
  ⟨0, .one, .one, .right, .right⟩,
  ⟨4, .one, .zero, .right, .left⟩,
  ⟨4, .one, .blank, .right, .left⟩,
  ⟨1, .zero, .blank, .right, .left⟩,
  ⟨1, .zero, .blank, .stay, .stay⟩,
  ⟨2, .one, .zero, .stay, .left⟩,
  ⟨3, .blank, .blank, .stay, .stay⟩,
  ⟨5, .zero, .zero, .left, .stay⟩,
  ⟨3, .blank, .zero, .left, .stay⟩,
  ⟨3, .blank, .one, .left, .stay⟩,
  ⟨3, .zero, .one, .right, .stay⟩,
  ⟨5, .blank, .one, .stay, .stay⟩,
  ⟨0, .one, .blank, .left, .left⟩,
  ⟨1, .blank, .one, .right, .stay⟩,
  ⟨3, .zero, .zero, .left, .right⟩,
  ⟨3, .one, .blank, .right, .stay⟩,
  ⟨3, .zero, .blank, .left, .left⟩,
  ⟨1, .one, .one, .left, .right⟩,
  ⟨1, .blank, .blank, .right, .stay⟩,
  ⟨3, .blank, .blank, .right, .right⟩,
  ⟨3, .zero, .zero, .right, .right⟩,
  ⟨4, .zero, .blank, .stay, .left⟩,
  ⟨1, .blank, .zero, .right, .stay⟩,
  ⟨2, .zero, .blank, .stay, .left⟩,
  ⟨2, .one, .one, .stay, .right⟩,
  ⟨1, .blank, .one, .left, .stay⟩,
  ⟨1, .zero, .zero, .right, .left⟩,
  ⟨1, .zero, .one, .left, .left⟩,
  ⟨3, .zero, .blank, .stay, .stay⟩,
  ⟨4, .zero, .one, .right, .right⟩,
  ⟨2, .blank, .one, .left, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
