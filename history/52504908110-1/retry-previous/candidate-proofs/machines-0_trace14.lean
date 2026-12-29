import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨4, .zero, .one, .stay, .stay⟩,
  ⟨1, .zero, .zero, .right, .right⟩,
  ⟨5, .zero, .one, .left, .right⟩,
  ⟨0, .blank, .one, .left, .left⟩,
  ⟨2, .blank, .zero, .right, .right⟩,
  ⟨3, .one, .blank, .stay, .stay⟩,
  ⟨5, .one, .zero, .left, .right⟩,
  ⟨2, .one, .zero, .right, .right⟩,
  ⟨4, .zero, .blank, .right, .left⟩,
  ⟨3, .one, .blank, .left, .left⟩,
  ⟨0, .one, .zero, .left, .right⟩,
  ⟨5, .blank, .blank, .left, .left⟩,
  ⟨1, .one, .blank, .left, .left⟩,
  ⟨2, .blank, .zero, .right, .left⟩,
  ⟨0, .one, .blank, .right, .right⟩,
  ⟨4, .blank, .blank, .stay, .stay⟩,
  ⟨5, .blank, .zero, .left, .left⟩,
  ⟨4, .zero, .one, .right, .right⟩,
  ⟨5, .one, .one, .stay, .left⟩,
  ⟨3, .zero, .blank, .right, .left⟩,
  ⟨0, .blank, .blank, .right, .stay⟩,
  ⟨2, .zero, .zero, .left, .stay⟩,
  ⟨3, .zero, .blank, .stay, .right⟩,
  ⟨2, .blank, .blank, .left, .left⟩,
  ⟨0, .zero, .zero, .stay, .right⟩,
  ⟨4, .one, .zero, .stay, .stay⟩,
  ⟨4, .blank, .zero, .right, .right⟩,
  ⟨2, .blank, .zero, .right, .stay⟩,
  ⟨0, .one, .zero, .right, .right⟩,
  ⟨0, .zero, .blank, .right, .left⟩,
  ⟨2, .blank, .one, .left, .right⟩,
  ⟨4, .blank, .zero, .right, .left⟩,
  ⟨1, .zero, .blank, .right, .right⟩,
  ⟨2, .zero, .one, .right, .right⟩,
  ⟨1, .blank, .one, .left, .right⟩,
  ⟨1, .one, .zero, .stay, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
