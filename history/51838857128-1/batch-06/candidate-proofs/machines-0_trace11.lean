import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨4, .one, .zero, .left, .stay⟩,
  ⟨3, .zero, .zero, .right, .right⟩,
  ⟨1, .one, .blank, .left, .right⟩,
  ⟨0, .blank, .blank, .right, .left⟩,
  ⟨1, .blank, .blank, .left, .left⟩,
  ⟨4, .zero, .blank, .left, .right⟩,
  ⟨3, .blank, .blank, .left, .left⟩,
  ⟨4, .zero, .one, .left, .left⟩,
  ⟨0, .one, .blank, .left, .left⟩,
  ⟨0, .one, .zero, .stay, .left⟩,
  ⟨3, .blank, .one, .left, .stay⟩,
  ⟨1, .blank, .zero, .stay, .left⟩,
  ⟨5, .one, .blank, .stay, .right⟩,
  ⟨5, .one, .one, .right, .stay⟩,
  ⟨5, .blank, .blank, .left, .left⟩,
  ⟨1, .zero, .one, .right, .left⟩,
  ⟨4, .zero, .one, .left, .right⟩,
  ⟨4, .one, .blank, .left, .stay⟩,
  ⟨1, .one, .zero, .left, .left⟩,
  ⟨4, .zero, .blank, .left, .right⟩,
  ⟨0, .zero, .zero, .right, .right⟩,
  ⟨3, .one, .one, .stay, .right⟩,
  ⟨2, .zero, .blank, .left, .left⟩,
  ⟨2, .one, .zero, .stay, .left⟩,
  ⟨2, .blank, .zero, .right, .right⟩,
  ⟨5, .blank, .zero, .right, .right⟩,
  ⟨2, .blank, .zero, .left, .left⟩,
  ⟨3, .zero, .zero, .left, .right⟩,
  ⟨1, .one, .one, .right, .stay⟩,
  ⟨2, .zero, .one, .stay, .stay⟩,
  ⟨5, .one, .one, .stay, .right⟩,
  ⟨4, .one, .blank, .right, .right⟩,
  ⟨2, .zero, .one, .stay, .right⟩,
  ⟨2, .blank, .blank, .stay, .stay⟩,
  ⟨1, .one, .zero, .left, .stay⟩,
  ⟨1, .one, .one, .right, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
