import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨1, .blank, .blank, .stay, .stay⟩,
  ⟨1, .one, .blank, .left, .left⟩,
  ⟨1, .blank, .zero, .stay, .stay⟩,
  ⟨0, .blank, .zero, .left, .right⟩,
  ⟨0, .zero, .one, .right, .stay⟩,
  ⟨0, .blank, .zero, .left, .right⟩,
  ⟨4, .blank, .blank, .right, .right⟩,
  ⟨4, .one, .one, .left, .left⟩,
  ⟨1, .zero, .one, .stay, .right⟩,
  ⟨1, .zero, .one, .right, .stay⟩,
  ⟨0, .zero, .one, .stay, .stay⟩,
  ⟨1, .blank, .zero, .stay, .stay⟩,
  ⟨1, .blank, .zero, .left, .stay⟩,
  ⟨3, .zero, .blank, .right, .stay⟩,
  ⟨3, .blank, .blank, .right, .left⟩,
  ⟨5, .one, .blank, .right, .stay⟩,
  ⟨5, .one, .one, .stay, .left⟩,
  ⟨3, .zero, .one, .stay, .stay⟩,
  ⟨5, .one, .one, .left, .left⟩,
  ⟨5, .one, .one, .stay, .right⟩,
  ⟨4, .zero, .zero, .right, .left⟩,
  ⟨2, .zero, .one, .stay, .stay⟩,
  ⟨2, .blank, .blank, .right, .right⟩,
  ⟨5, .blank, .blank, .left, .left⟩,
  ⟨1, .zero, .one, .left, .right⟩,
  ⟨3, .blank, .zero, .left, .stay⟩,
  ⟨1, .one, .blank, .left, .stay⟩,
  ⟨3, .blank, .one, .stay, .right⟩,
  ⟨2, .zero, .blank, .stay, .left⟩,
  ⟨0, .one, .one, .right, .right⟩,
  ⟨4, .blank, .zero, .right, .stay⟩,
  ⟨1, .blank, .one, .left, .right⟩,
  ⟨4, .zero, .blank, .right, .right⟩,
  ⟨1, .one, .zero, .left, .right⟩,
  ⟨3, .zero, .blank, .stay, .left⟩,
  ⟨1, .one, .blank, .right, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
