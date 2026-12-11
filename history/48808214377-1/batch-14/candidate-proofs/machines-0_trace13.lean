import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨2, .blank, .blank, .right, .right⟩,
  ⟨1, .one, .blank, .left, .left⟩,
  ⟨4, .one, .one, .right, .stay⟩,
  ⟨4, .one, .zero, .left, .left⟩,
  ⟨5, .zero, .zero, .right, .stay⟩,
  ⟨4, .one, .zero, .right, .left⟩,
  ⟨4, .blank, .blank, .left, .right⟩,
  ⟨2, .blank, .one, .right, .right⟩,
  ⟨1, .blank, .one, .left, .left⟩,
  ⟨1, .blank, .one, .left, .left⟩,
  ⟨4, .one, .one, .stay, .stay⟩,
  ⟨1, .zero, .one, .left, .stay⟩,
  ⟨2, .blank, .one, .stay, .stay⟩,
  ⟨4, .blank, .zero, .right, .left⟩,
  ⟨3, .blank, .blank, .right, .right⟩,
  ⟨5, .blank, .zero, .left, .right⟩,
  ⟨1, .one, .blank, .stay, .right⟩,
  ⟨1, .blank, .one, .stay, .right⟩,
  ⟨0, .one, .zero, .left, .left⟩,
  ⟨0, .blank, .zero, .stay, .left⟩,
  ⟨2, .zero, .one, .left, .right⟩,
  ⟨1, .zero, .zero, .stay, .right⟩,
  ⟨4, .zero, .one, .left, .right⟩,
  ⟨0, .zero, .one, .left, .right⟩,
  ⟨2, .one, .blank, .left, .right⟩,
  ⟨0, .one, .blank, .left, .right⟩,
  ⟨1, .blank, .blank, .stay, .stay⟩,
  ⟨0, .one, .blank, .stay, .left⟩,
  ⟨1, .one, .blank, .stay, .stay⟩,
  ⟨2, .zero, .blank, .right, .right⟩,
  ⟨0, .blank, .zero, .stay, .left⟩,
  ⟨5, .zero, .zero, .right, .stay⟩,
  ⟨2, .one, .one, .stay, .right⟩,
  ⟨0, .zero, .blank, .right, .right⟩,
  ⟨4, .one, .one, .stay, .right⟩,
  ⟨1, .zero, .blank, .stay, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
