import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨1, .zero, .one, .left, .stay⟩,
  ⟨0, .one, .one, .stay, .left⟩,
  ⟨0, .zero, .one, .right, .stay⟩,
  ⟨0, .zero, .blank, .right, .stay⟩,
  ⟨5, .blank, .blank, .right, .left⟩,
  ⟨0, .zero, .blank, .left, .stay⟩,
  ⟨0, .one, .zero, .right, .right⟩,
  ⟨2, .zero, .one, .right, .right⟩,
  ⟨4, .one, .blank, .left, .stay⟩,
  ⟨1, .one, .blank, .right, .stay⟩,
  ⟨3, .one, .one, .left, .right⟩,
  ⟨3, .zero, .blank, .stay, .stay⟩,
  ⟨0, .one, .blank, .stay, .stay⟩,
  ⟨5, .blank, .zero, .stay, .left⟩,
  ⟨2, .one, .one, .right, .stay⟩,
  ⟨1, .zero, .zero, .right, .right⟩,
  ⟨4, .blank, .zero, .stay, .left⟩,
  ⟨4, .one, .blank, .stay, .stay⟩,
  ⟨3, .one, .one, .left, .stay⟩,
  ⟨1, .zero, .zero, .stay, .right⟩,
  ⟨0, .one, .zero, .left, .left⟩,
  ⟨3, .one, .blank, .right, .right⟩,
  ⟨0, .one, .blank, .stay, .right⟩,
  ⟨5, .zero, .one, .right, .stay⟩,
  ⟨0, .blank, .one, .right, .stay⟩,
  ⟨4, .one, .one, .left, .right⟩,
  ⟨3, .blank, .blank, .stay, .stay⟩,
  ⟨4, .one, .one, .right, .stay⟩,
  ⟨0, .blank, .zero, .right, .left⟩,
  ⟨0, .one, .blank, .right, .left⟩,
  ⟨5, .zero, .blank, .left, .right⟩,
  ⟨5, .blank, .zero, .stay, .stay⟩,
  ⟨3, .blank, .one, .stay, .right⟩,
  ⟨0, .zero, .blank, .stay, .left⟩,
  ⟨5, .one, .zero, .right, .right⟩,
  ⟨3, .blank, .zero, .left, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
