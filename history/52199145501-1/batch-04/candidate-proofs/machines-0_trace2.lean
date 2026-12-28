import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨2, .one, .zero, .stay, .right⟩,
  ⟨5, .one, .zero, .left, .stay⟩,
  ⟨3, .zero, .one, .left, .left⟩,
  ⟨2, .one, .blank, .left, .left⟩,
  ⟨4, .zero, .zero, .left, .right⟩,
  ⟨2, .zero, .one, .right, .stay⟩,
  ⟨0, .one, .zero, .left, .right⟩,
  ⟨4, .zero, .blank, .left, .left⟩,
  ⟨5, .blank, .blank, .right, .left⟩,
  ⟨3, .blank, .blank, .left, .right⟩,
  ⟨2, .zero, .zero, .left, .left⟩,
  ⟨1, .one, .one, .stay, .left⟩,
  ⟨5, .blank, .zero, .right, .right⟩,
  ⟨3, .blank, .zero, .right, .left⟩,
  ⟨2, .blank, .blank, .stay, .left⟩,
  ⟨2, .one, .blank, .stay, .stay⟩,
  ⟨1, .blank, .blank, .right, .left⟩,
  ⟨4, .blank, .one, .stay, .left⟩,
  ⟨4, .blank, .one, .left, .left⟩,
  ⟨2, .blank, .blank, .stay, .left⟩,
  ⟨5, .blank, .zero, .left, .stay⟩,
  ⟨0, .zero, .zero, .stay, .right⟩,
  ⟨3, .zero, .one, .left, .left⟩,
  ⟨2, .zero, .one, .right, .stay⟩,
  ⟨1, .blank, .zero, .stay, .left⟩,
  ⟨2, .blank, .one, .right, .left⟩,
  ⟨2, .zero, .one, .right, .stay⟩,
  ⟨2, .blank, .blank, .left, .right⟩,
  ⟨3, .zero, .blank, .stay, .right⟩,
  ⟨0, .one, .blank, .right, .stay⟩,
  ⟨1, .one, .blank, .stay, .stay⟩,
  ⟨1, .one, .one, .left, .right⟩,
  ⟨3, .one, .one, .right, .stay⟩,
  ⟨0, .blank, .zero, .left, .right⟩,
  ⟨1, .blank, .zero, .right, .left⟩,
  ⟨5, .zero, .zero, .stay, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
