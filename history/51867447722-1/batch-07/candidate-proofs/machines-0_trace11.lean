import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨5, .zero, .blank, .right, .left⟩,
  ⟨4, .blank, .blank, .right, .left⟩,
  ⟨2, .blank, .blank, .right, .stay⟩,
  ⟨1, .zero, .one, .right, .right⟩,
  ⟨3, .zero, .one, .right, .right⟩,
  ⟨0, .blank, .blank, .stay, .stay⟩,
  ⟨1, .one, .blank, .left, .right⟩,
  ⟨4, .zero, .blank, .left, .stay⟩,
  ⟨0, .blank, .zero, .stay, .left⟩,
  ⟨3, .one, .one, .stay, .left⟩,
  ⟨3, .blank, .blank, .left, .stay⟩,
  ⟨3, .one, .blank, .right, .stay⟩,
  ⟨1, .one, .blank, .left, .right⟩,
  ⟨1, .blank, .one, .right, .right⟩,
  ⟨3, .one, .blank, .left, .left⟩,
  ⟨2, .zero, .blank, .right, .stay⟩,
  ⟨2, .blank, .zero, .stay, .right⟩,
  ⟨4, .one, .blank, .right, .stay⟩,
  ⟨1, .blank, .one, .right, .left⟩,
  ⟨5, .blank, .blank, .stay, .left⟩,
  ⟨1, .blank, .blank, .stay, .stay⟩,
  ⟨3, .zero, .one, .left, .stay⟩,
  ⟨4, .blank, .one, .right, .right⟩,
  ⟨3, .blank, .blank, .stay, .stay⟩,
  ⟨2, .one, .zero, .stay, .right⟩,
  ⟨0, .one, .zero, .left, .right⟩,
  ⟨5, .zero, .zero, .stay, .right⟩,
  ⟨5, .one, .blank, .left, .right⟩,
  ⟨5, .zero, .blank, .left, .right⟩,
  ⟨3, .blank, .blank, .left, .stay⟩,
  ⟨4, .blank, .blank, .left, .right⟩,
  ⟨4, .blank, .one, .stay, .stay⟩,
  ⟨5, .blank, .one, .stay, .right⟩,
  ⟨2, .zero, .blank, .stay, .left⟩,
  ⟨1, .zero, .zero, .stay, .right⟩,
  ⟨1, .blank, .zero, .left, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
