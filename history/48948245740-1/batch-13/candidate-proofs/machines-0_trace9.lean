import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨5, .blank, .zero, .stay, .stay⟩,
  ⟨3, .zero, .blank, .left, .right⟩,
  ⟨2, .one, .one, .stay, .right⟩,
  ⟨4, .blank, .blank, .left, .left⟩,
  ⟨3, .zero, .one, .right, .right⟩,
  ⟨0, .blank, .zero, .right, .left⟩,
  ⟨3, .zero, .blank, .left, .right⟩,
  ⟨1, .blank, .one, .right, .right⟩,
  ⟨4, .blank, .blank, .stay, .left⟩,
  ⟨3, .blank, .one, .left, .left⟩,
  ⟨4, .zero, .blank, .stay, .stay⟩,
  ⟨3, .one, .blank, .right, .stay⟩,
  ⟨5, .blank, .zero, .stay, .left⟩,
  ⟨4, .blank, .one, .left, .right⟩,
  ⟨5, .zero, .zero, .right, .right⟩,
  ⟨0, .blank, .blank, .left, .right⟩,
  ⟨0, .blank, .zero, .left, .stay⟩,
  ⟨2, .blank, .blank, .stay, .right⟩,
  ⟨1, .zero, .zero, .stay, .left⟩,
  ⟨4, .zero, .zero, .right, .left⟩,
  ⟨0, .blank, .zero, .left, .stay⟩,
  ⟨3, .blank, .zero, .left, .left⟩,
  ⟨3, .blank, .blank, .left, .stay⟩,
  ⟨5, .zero, .zero, .right, .left⟩,
  ⟨2, .blank, .blank, .right, .right⟩,
  ⟨2, .one, .one, .right, .right⟩,
  ⟨5, .one, .blank, .right, .right⟩,
  ⟨4, .zero, .one, .left, .stay⟩,
  ⟨1, .one, .zero, .right, .stay⟩,
  ⟨0, .blank, .blank, .right, .stay⟩,
  ⟨4, .zero, .one, .left, .right⟩,
  ⟨3, .zero, .blank, .right, .left⟩,
  ⟨5, .zero, .one, .stay, .stay⟩,
  ⟨5, .one, .zero, .left, .right⟩,
  ⟨5, .blank, .one, .right, .left⟩,
  ⟨0, .blank, .zero, .left, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
