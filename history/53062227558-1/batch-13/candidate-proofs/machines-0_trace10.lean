import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨0, .one, .one, .right, .right⟩,
  ⟨0, .one, .one, .left, .left⟩,
  ⟨1, .zero, .zero, .left, .left⟩,
  ⟨3, .one, .zero, .left, .left⟩,
  ⟨3, .zero, .one, .right, .right⟩,
  ⟨2, .blank, .one, .stay, .right⟩,
  ⟨1, .one, .blank, .right, .right⟩,
  ⟨5, .zero, .zero, .right, .stay⟩,
  ⟨3, .zero, .blank, .stay, .stay⟩,
  ⟨5, .blank, .zero, .stay, .stay⟩,
  ⟨4, .one, .blank, .right, .right⟩,
  ⟨0, .one, .one, .left, .stay⟩,
  ⟨4, .zero, .zero, .left, .right⟩,
  ⟨1, .one, .zero, .stay, .stay⟩,
  ⟨3, .blank, .zero, .stay, .stay⟩,
  ⟨1, .blank, .blank, .stay, .left⟩,
  ⟨5, .one, .one, .stay, .stay⟩,
  ⟨0, .one, .zero, .stay, .right⟩,
  ⟨3, .one, .blank, .stay, .right⟩,
  ⟨4, .one, .blank, .right, .left⟩,
  ⟨3, .zero, .zero, .right, .right⟩,
  ⟨4, .zero, .blank, .left, .right⟩,
  ⟨5, .blank, .one, .left, .left⟩,
  ⟨0, .one, .one, .left, .left⟩,
  ⟨3, .one, .blank, .stay, .right⟩,
  ⟨2, .zero, .blank, .stay, .stay⟩,
  ⟨5, .blank, .zero, .right, .stay⟩,
  ⟨3, .zero, .one, .left, .right⟩,
  ⟨4, .one, .one, .stay, .left⟩,
  ⟨5, .one, .blank, .right, .stay⟩,
  ⟨1, .blank, .zero, .left, .stay⟩,
  ⟨0, .one, .blank, .right, .stay⟩,
  ⟨0, .blank, .blank, .stay, .right⟩,
  ⟨4, .zero, .zero, .left, .left⟩,
  ⟨1, .one, .zero, .stay, .right⟩,
  ⟨3, .blank, .zero, .left, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
