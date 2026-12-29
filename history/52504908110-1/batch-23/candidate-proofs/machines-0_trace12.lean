import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨1, .zero, .blank, .left, .left⟩,
  ⟨4, .zero, .one, .stay, .right⟩,
  ⟨0, .blank, .blank, .left, .stay⟩,
  ⟨3, .blank, .zero, .left, .right⟩,
  ⟨4, .zero, .one, .stay, .left⟩,
  ⟨4, .one, .one, .right, .left⟩,
  ⟨2, .blank, .zero, .right, .right⟩,
  ⟨1, .one, .one, .stay, .right⟩,
  ⟨1, .one, .zero, .stay, .left⟩,
  ⟨1, .blank, .zero, .right, .left⟩,
  ⟨4, .one, .blank, .left, .left⟩,
  ⟨0, .one, .zero, .left, .right⟩,
  ⟨0, .one, .blank, .left, .right⟩,
  ⟨4, .blank, .blank, .right, .stay⟩,
  ⟨3, .one, .blank, .left, .left⟩,
  ⟨0, .blank, .one, .right, .left⟩,
  ⟨3, .blank, .one, .left, .stay⟩,
  ⟨5, .one, .blank, .left, .right⟩,
  ⟨5, .blank, .blank, .stay, .stay⟩,
  ⟨3, .zero, .blank, .right, .stay⟩,
  ⟨4, .one, .zero, .stay, .right⟩,
  ⟨2, .zero, .blank, .right, .right⟩,
  ⟨3, .one, .blank, .left, .right⟩,
  ⟨0, .blank, .zero, .left, .stay⟩,
  ⟨4, .blank, .blank, .stay, .right⟩,
  ⟨3, .zero, .one, .left, .stay⟩,
  ⟨3, .one, .one, .left, .left⟩,
  ⟨3, .zero, .zero, .stay, .right⟩,
  ⟨3, .zero, .one, .stay, .stay⟩,
  ⟨3, .one, .one, .left, .stay⟩,
  ⟨4, .blank, .one, .stay, .right⟩,
  ⟨3, .one, .one, .right, .left⟩,
  ⟨3, .blank, .blank, .right, .right⟩,
  ⟨3, .blank, .zero, .stay, .right⟩,
  ⟨4, .zero, .one, .stay, .left⟩,
  ⟨0, .one, .one, .right, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
