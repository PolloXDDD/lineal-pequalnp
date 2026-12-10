import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨0, .blank, .zero, .left, .left⟩,
  ⟨0, .blank, .zero, .stay, .right⟩,
  ⟨5, .one, .one, .left, .right⟩,
  ⟨2, .one, .one, .right, .left⟩,
  ⟨4, .blank, .one, .stay, .stay⟩,
  ⟨3, .zero, .one, .left, .left⟩,
  ⟨0, .one, .zero, .stay, .left⟩,
  ⟨0, .blank, .zero, .right, .stay⟩,
  ⟨1, .zero, .blank, .right, .left⟩,
  ⟨1, .one, .one, .right, .left⟩,
  ⟨0, .one, .one, .right, .left⟩,
  ⟨4, .blank, .zero, .stay, .right⟩,
  ⟨0, .one, .zero, .stay, .stay⟩,
  ⟨2, .one, .one, .right, .right⟩,
  ⟨2, .one, .one, .left, .right⟩,
  ⟨5, .blank, .blank, .left, .stay⟩,
  ⟨5, .blank, .blank, .left, .right⟩,
  ⟨0, .blank, .blank, .left, .right⟩,
  ⟨2, .blank, .one, .right, .stay⟩,
  ⟨0, .zero, .blank, .stay, .right⟩,
  ⟨2, .one, .blank, .right, .right⟩,
  ⟨3, .zero, .zero, .left, .stay⟩,
  ⟨4, .zero, .zero, .stay, .right⟩,
  ⟨2, .blank, .blank, .right, .right⟩,
  ⟨2, .zero, .one, .right, .stay⟩,
  ⟨2, .zero, .zero, .right, .stay⟩,
  ⟨1, .blank, .one, .left, .stay⟩,
  ⟨1, .blank, .one, .stay, .right⟩,
  ⟨3, .one, .one, .right, .right⟩,
  ⟨5, .one, .blank, .left, .right⟩,
  ⟨2, .one, .blank, .right, .right⟩,
  ⟨2, .one, .one, .right, .left⟩,
  ⟨4, .zero, .one, .stay, .right⟩,
  ⟨1, .one, .zero, .stay, .right⟩,
  ⟨0, .one, .zero, .right, .left⟩,
  ⟨0, .one, .zero, .left, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
