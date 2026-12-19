import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨0, .zero, .blank, .stay, .left⟩,
  ⟨4, .one, .one, .stay, .left⟩,
  ⟨2, .one, .zero, .right, .stay⟩,
  ⟨3, .blank, .one, .right, .right⟩,
  ⟨5, .zero, .blank, .stay, .stay⟩,
  ⟨0, .zero, .one, .stay, .stay⟩,
  ⟨1, .one, .blank, .stay, .stay⟩,
  ⟨4, .one, .blank, .right, .right⟩,
  ⟨3, .one, .one, .right, .stay⟩,
  ⟨3, .one, .blank, .stay, .stay⟩,
  ⟨4, .one, .zero, .stay, .left⟩,
  ⟨0, .blank, .one, .stay, .right⟩,
  ⟨0, .zero, .one, .left, .right⟩,
  ⟨3, .zero, .blank, .right, .left⟩,
  ⟨1, .zero, .one, .right, .left⟩,
  ⟨5, .one, .blank, .right, .right⟩,
  ⟨5, .blank, .zero, .stay, .right⟩,
  ⟨4, .zero, .zero, .stay, .left⟩,
  ⟨3, .one, .zero, .left, .left⟩,
  ⟨3, .blank, .zero, .stay, .left⟩,
  ⟨5, .one, .zero, .left, .left⟩,
  ⟨5, .blank, .blank, .left, .right⟩,
  ⟨5, .blank, .zero, .right, .right⟩,
  ⟨0, .blank, .zero, .stay, .left⟩,
  ⟨1, .one, .one, .stay, .left⟩,
  ⟨5, .zero, .blank, .left, .stay⟩,
  ⟨1, .one, .zero, .stay, .right⟩,
  ⟨3, .one, .one, .right, .right⟩,
  ⟨4, .blank, .one, .right, .stay⟩,
  ⟨1, .blank, .one, .right, .stay⟩,
  ⟨4, .one, .blank, .right, .right⟩,
  ⟨5, .zero, .blank, .right, .right⟩,
  ⟨5, .one, .blank, .stay, .right⟩,
  ⟨5, .zero, .one, .stay, .stay⟩,
  ⟨1, .zero, .blank, .left, .right⟩,
  ⟨1, .blank, .zero, .left, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
