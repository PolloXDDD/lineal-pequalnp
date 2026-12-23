import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨4, .zero, .blank, .right, .left⟩,
  ⟨5, .blank, .blank, .stay, .right⟩,
  ⟨4, .zero, .zero, .stay, .right⟩,
  ⟨4, .zero, .blank, .stay, .stay⟩,
  ⟨2, .zero, .blank, .right, .right⟩,
  ⟨0, .one, .zero, .left, .left⟩,
  ⟨0, .blank, .blank, .right, .right⟩,
  ⟨1, .one, .one, .left, .stay⟩,
  ⟨5, .zero, .blank, .stay, .stay⟩,
  ⟨1, .one, .zero, .right, .right⟩,
  ⟨1, .blank, .zero, .stay, .left⟩,
  ⟨3, .one, .one, .left, .left⟩,
  ⟨3, .one, .blank, .left, .stay⟩,
  ⟨5, .one, .blank, .stay, .right⟩,
  ⟨0, .one, .zero, .left, .right⟩,
  ⟨1, .one, .one, .right, .stay⟩,
  ⟨1, .zero, .blank, .left, .right⟩,
  ⟨4, .blank, .zero, .stay, .stay⟩,
  ⟨5, .one, .zero, .left, .stay⟩,
  ⟨5, .zero, .zero, .stay, .right⟩,
  ⟨2, .one, .blank, .right, .left⟩,
  ⟨2, .one, .zero, .right, .stay⟩,
  ⟨2, .blank, .blank, .right, .stay⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .one, .right, .right⟩,
  ⟨1, .one, .blank, .right, .right⟩,
  ⟨0, .blank, .one, .right, .right⟩,
  ⟨4, .blank, .one, .right, .left⟩,
  ⟨4, .blank, .zero, .left, .stay⟩,
  ⟨5, .one, .blank, .left, .left⟩,
  ⟨5, .one, .one, .right, .stay⟩,
  ⟨0, .one, .one, .stay, .stay⟩,
  ⟨0, .zero, .one, .left, .left⟩,
  ⟨5, .one, .blank, .left, .left⟩,
  ⟨4, .zero, .blank, .right, .right⟩,
  ⟨4, .one, .blank, .left, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
