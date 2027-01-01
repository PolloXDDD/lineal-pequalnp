import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨5, .zero, .zero, .stay, .left⟩,
  ⟨1, .zero, .blank, .right, .left⟩,
  ⟨3, .blank, .one, .stay, .stay⟩,
  ⟨3, .zero, .one, .stay, .right⟩,
  ⟨1, .zero, .one, .left, .stay⟩,
  ⟨4, .blank, .blank, .stay, .right⟩,
  ⟨2, .blank, .one, .right, .stay⟩,
  ⟨0, .zero, .blank, .stay, .left⟩,
  ⟨4, .blank, .zero, .stay, .stay⟩,
  ⟨3, .blank, .zero, .right, .stay⟩,
  ⟨1, .blank, .one, .stay, .right⟩,
  ⟨3, .one, .blank, .stay, .right⟩,
  ⟨5, .blank, .blank, .right, .stay⟩,
  ⟨1, .zero, .blank, .left, .left⟩,
  ⟨3, .blank, .blank, .stay, .right⟩,
  ⟨2, .zero, .zero, .left, .stay⟩,
  ⟨1, .one, .one, .left, .stay⟩,
  ⟨5, .zero, .blank, .left, .stay⟩,
  ⟨4, .one, .one, .stay, .right⟩,
  ⟨2, .blank, .blank, .stay, .left⟩,
  ⟨5, .one, .blank, .stay, .right⟩,
  ⟨3, .blank, .zero, .right, .stay⟩,
  ⟨0, .zero, .blank, .left, .left⟩,
  ⟨3, .blank, .blank, .left, .left⟩,
  ⟨2, .one, .blank, .left, .stay⟩,
  ⟨1, .zero, .zero, .right, .right⟩,
  ⟨5, .one, .one, .right, .stay⟩,
  ⟨3, .one, .one, .stay, .right⟩,
  ⟨1, .blank, .zero, .right, .right⟩,
  ⟨4, .blank, .zero, .stay, .left⟩,
  ⟨5, .blank, .zero, .right, .stay⟩,
  ⟨5, .one, .zero, .right, .stay⟩,
  ⟨0, .one, .blank, .left, .left⟩,
  ⟨0, .one, .zero, .left, .right⟩,
  ⟨3, .blank, .zero, .left, .stay⟩,
  ⟨2, .blank, .one, .left, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
