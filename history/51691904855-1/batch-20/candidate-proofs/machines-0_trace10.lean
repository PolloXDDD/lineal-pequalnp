import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨2, .one, .zero, .left, .stay⟩,
  ⟨5, .zero, .blank, .stay, .stay⟩,
  ⟨1, .one, .blank, .stay, .right⟩,
  ⟨2, .one, .one, .left, .right⟩,
  ⟨2, .zero, .zero, .stay, .left⟩,
  ⟨0, .blank, .blank, .stay, .right⟩,
  ⟨0, .zero, .blank, .left, .right⟩,
  ⟨1, .zero, .zero, .left, .left⟩,
  ⟨5, .zero, .zero, .left, .left⟩,
  ⟨5, .blank, .one, .right, .stay⟩,
  ⟨4, .one, .zero, .right, .left⟩,
  ⟨2, .zero, .zero, .left, .right⟩,
  ⟨3, .blank, .blank, .stay, .stay⟩,
  ⟨5, .blank, .blank, .right, .right⟩,
  ⟨4, .zero, .zero, .left, .left⟩,
  ⟨3, .blank, .blank, .stay, .stay⟩,
  ⟨4, .blank, .zero, .left, .stay⟩,
  ⟨1, .zero, .blank, .left, .stay⟩,
  ⟨1, .zero, .one, .left, .right⟩,
  ⟨5, .one, .blank, .left, .stay⟩,
  ⟨1, .zero, .blank, .right, .right⟩,
  ⟨1, .one, .one, .right, .right⟩,
  ⟨5, .zero, .zero, .stay, .left⟩,
  ⟨5, .zero, .one, .right, .stay⟩,
  ⟨0, .zero, .one, .right, .left⟩,
  ⟨2, .one, .one, .left, .right⟩,
  ⟨1, .blank, .zero, .stay, .right⟩,
  ⟨3, .blank, .blank, .stay, .stay⟩,
  ⟨4, .one, .zero, .left, .left⟩,
  ⟨0, .zero, .blank, .left, .stay⟩,
  ⟨1, .blank, .one, .right, .stay⟩,
  ⟨2, .zero, .blank, .stay, .right⟩,
  ⟨0, .blank, .one, .left, .left⟩,
  ⟨3, .one, .blank, .right, .right⟩,
  ⟨2, .one, .blank, .left, .right⟩,
  ⟨3, .one, .one, .right, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
