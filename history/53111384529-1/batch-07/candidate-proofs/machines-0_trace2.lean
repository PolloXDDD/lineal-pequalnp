import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨1, .one, .zero, .left, .right⟩,
  ⟨0, .one, .blank, .left, .right⟩,
  ⟨4, .blank, .blank, .left, .right⟩,
  ⟨3, .zero, .blank, .left, .stay⟩,
  ⟨1, .one, .zero, .right, .right⟩,
  ⟨3, .zero, .blank, .right, .left⟩,
  ⟨5, .one, .one, .right, .right⟩,
  ⟨2, .zero, .blank, .stay, .left⟩,
  ⟨1, .zero, .blank, .left, .stay⟩,
  ⟨4, .zero, .zero, .stay, .left⟩,
  ⟨1, .zero, .blank, .left, .left⟩,
  ⟨1, .blank, .zero, .left, .left⟩,
  ⟨5, .one, .zero, .left, .left⟩,
  ⟨3, .one, .zero, .stay, .right⟩,
  ⟨4, .blank, .blank, .stay, .stay⟩,
  ⟨3, .one, .blank, .stay, .stay⟩,
  ⟨5, .zero, .blank, .stay, .stay⟩,
  ⟨5, .one, .one, .left, .stay⟩,
  ⟨4, .zero, .one, .left, .right⟩,
  ⟨2, .blank, .zero, .left, .right⟩,
  ⟨3, .zero, .one, .right, .right⟩,
  ⟨0, .one, .one, .stay, .right⟩,
  ⟨2, .blank, .one, .right, .left⟩,
  ⟨5, .zero, .zero, .right, .right⟩,
  ⟨0, .blank, .zero, .stay, .stay⟩,
  ⟨2, .one, .zero, .stay, .left⟩,
  ⟨4, .one, .zero, .stay, .stay⟩,
  ⟨2, .blank, .zero, .right, .left⟩,
  ⟨5, .blank, .zero, .right, .stay⟩,
  ⟨5, .zero, .blank, .left, .right⟩,
  ⟨0, .blank, .blank, .right, .left⟩,
  ⟨0, .blank, .blank, .right, .stay⟩,
  ⟨0, .zero, .blank, .left, .right⟩,
  ⟨0, .one, .blank, .right, .stay⟩,
  ⟨0, .zero, .one, .stay, .left⟩,
  ⟨2, .zero, .one, .right, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
