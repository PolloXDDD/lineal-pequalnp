import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨3, .blank, .one, .stay, .right⟩,
  ⟨1, .blank, .one, .left, .stay⟩,
  ⟨2, .one, .blank, .right, .right⟩,
  ⟨1, .blank, .blank, .right, .right⟩,
  ⟨1, .one, .zero, .stay, .right⟩,
  ⟨0, .zero, .one, .right, .right⟩,
  ⟨3, .blank, .zero, .left, .stay⟩,
  ⟨1, .one, .blank, .stay, .left⟩,
  ⟨1, .zero, .one, .right, .left⟩,
  ⟨3, .one, .blank, .stay, .stay⟩,
  ⟨4, .one, .zero, .stay, .right⟩,
  ⟨0, .zero, .zero, .right, .right⟩,
  ⟨2, .zero, .zero, .left, .right⟩,
  ⟨2, .blank, .blank, .right, .left⟩,
  ⟨0, .blank, .one, .right, .right⟩,
  ⟨4, .one, .one, .stay, .stay⟩,
  ⟨3, .blank, .one, .right, .stay⟩,
  ⟨5, .blank, .one, .left, .right⟩,
  ⟨5, .zero, .blank, .left, .left⟩,
  ⟨5, .zero, .blank, .stay, .stay⟩,
  ⟨4, .blank, .zero, .right, .stay⟩,
  ⟨3, .zero, .one, .right, .stay⟩,
  ⟨4, .blank, .blank, .left, .right⟩,
  ⟨3, .zero, .zero, .left, .stay⟩,
  ⟨0, .zero, .one, .left, .stay⟩,
  ⟨3, .blank, .one, .right, .stay⟩,
  ⟨5, .one, .blank, .left, .stay⟩,
  ⟨0, .blank, .blank, .stay, .stay⟩,
  ⟨1, .zero, .one, .left, .left⟩,
  ⟨0, .blank, .one, .left, .left⟩,
  ⟨4, .zero, .zero, .stay, .right⟩,
  ⟨1, .blank, .one, .left, .right⟩,
  ⟨4, .one, .blank, .left, .right⟩,
  ⟨4, .one, .blank, .right, .stay⟩,
  ⟨3, .blank, .blank, .right, .stay⟩,
  ⟨1, .blank, .zero, .stay, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
