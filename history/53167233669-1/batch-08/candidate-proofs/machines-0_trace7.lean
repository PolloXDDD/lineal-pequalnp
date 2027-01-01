import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨4, .blank, .zero, .left, .stay⟩,
  ⟨1, .zero, .blank, .right, .right⟩,
  ⟨0, .zero, .one, .stay, .left⟩,
  ⟨4, .blank, .zero, .right, .right⟩,
  ⟨4, .blank, .zero, .left, .right⟩,
  ⟨3, .zero, .zero, .stay, .left⟩,
  ⟨2, .blank, .zero, .left, .left⟩,
  ⟨1, .blank, .one, .left, .right⟩,
  ⟨3, .one, .blank, .stay, .right⟩,
  ⟨3, .blank, .blank, .stay, .right⟩,
  ⟨2, .blank, .zero, .left, .left⟩,
  ⟨5, .zero, .blank, .right, .stay⟩,
  ⟨0, .blank, .zero, .right, .left⟩,
  ⟨4, .one, .one, .right, .stay⟩,
  ⟨4, .one, .one, .stay, .left⟩,
  ⟨3, .one, .zero, .stay, .stay⟩,
  ⟨5, .one, .zero, .right, .right⟩,
  ⟨1, .zero, .one, .left, .stay⟩,
  ⟨3, .blank, .blank, .left, .left⟩,
  ⟨2, .one, .one, .left, .right⟩,
  ⟨1, .zero, .blank, .left, .left⟩,
  ⟨2, .zero, .blank, .left, .right⟩,
  ⟨5, .one, .blank, .right, .right⟩,
  ⟨0, .zero, .blank, .left, .right⟩,
  ⟨0, .one, .zero, .right, .stay⟩,
  ⟨0, .zero, .blank, .stay, .stay⟩,
  ⟨0, .one, .blank, .right, .right⟩,
  ⟨2, .blank, .one, .left, .right⟩,
  ⟨2, .one, .blank, .left, .left⟩,
  ⟨3, .zero, .one, .stay, .stay⟩,
  ⟨3, .blank, .zero, .left, .right⟩,
  ⟨5, .blank, .zero, .stay, .stay⟩,
  ⟨3, .blank, .blank, .stay, .right⟩,
  ⟨4, .zero, .one, .left, .right⟩,
  ⟨1, .blank, .zero, .left, .left⟩,
  ⟨5, .blank, .blank, .left, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
