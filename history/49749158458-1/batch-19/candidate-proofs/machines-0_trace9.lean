import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨0, .blank, .one, .stay, .right⟩,
  ⟨1, .zero, .one, .stay, .left⟩,
  ⟨2, .blank, .zero, .left, .right⟩,
  ⟨3, .blank, .blank, .left, .left⟩,
  ⟨1, .one, .one, .stay, .right⟩,
  ⟨3, .blank, .one, .stay, .stay⟩,
  ⟨1, .one, .one, .right, .right⟩,
  ⟨1, .blank, .blank, .right, .left⟩,
  ⟨1, .one, .zero, .left, .left⟩,
  ⟨4, .one, .zero, .stay, .right⟩,
  ⟨2, .blank, .zero, .stay, .left⟩,
  ⟨3, .blank, .zero, .stay, .stay⟩,
  ⟨2, .blank, .blank, .left, .stay⟩,
  ⟨4, .one, .zero, .stay, .stay⟩,
  ⟨2, .one, .one, .stay, .left⟩,
  ⟨1, .one, .one, .stay, .left⟩,
  ⟨5, .one, .zero, .left, .left⟩,
  ⟨1, .blank, .zero, .right, .stay⟩,
  ⟨4, .one, .one, .stay, .right⟩,
  ⟨5, .zero, .one, .stay, .left⟩,
  ⟨5, .blank, .zero, .right, .right⟩,
  ⟨1, .zero, .blank, .right, .left⟩,
  ⟨5, .blank, .blank, .left, .left⟩,
  ⟨3, .zero, .zero, .left, .right⟩,
  ⟨3, .one, .blank, .stay, .stay⟩,
  ⟨1, .blank, .blank, .left, .right⟩,
  ⟨1, .one, .zero, .stay, .left⟩,
  ⟨2, .zero, .one, .left, .right⟩,
  ⟨1, .blank, .one, .stay, .stay⟩,
  ⟨0, .blank, .zero, .left, .left⟩,
  ⟨1, .blank, .one, .right, .stay⟩,
  ⟨0, .one, .blank, .stay, .right⟩,
  ⟨4, .one, .blank, .left, .stay⟩,
  ⟨1, .zero, .zero, .left, .stay⟩,
  ⟨2, .one, .zero, .left, .left⟩,
  ⟨0, .zero, .blank, .right, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
