import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨0, .zero, .blank, .right, .stay⟩,
  ⟨4, .zero, .zero, .left, .left⟩,
  ⟨0, .blank, .zero, .right, .right⟩,
  ⟨2, .one, .blank, .right, .stay⟩,
  ⟨5, .one, .blank, .right, .right⟩,
  ⟨2, .one, .one, .left, .right⟩,
  ⟨3, .zero, .one, .right, .right⟩,
  ⟨2, .one, .one, .stay, .left⟩,
  ⟨2, .one, .one, .right, .stay⟩,
  ⟨0, .one, .blank, .right, .stay⟩,
  ⟨3, .one, .zero, .right, .stay⟩,
  ⟨5, .one, .zero, .left, .stay⟩,
  ⟨4, .zero, .one, .right, .stay⟩,
  ⟨1, .blank, .blank, .stay, .right⟩,
  ⟨3, .one, .one, .stay, .left⟩,
  ⟨0, .one, .blank, .right, .left⟩,
  ⟨5, .blank, .zero, .stay, .right⟩,
  ⟨5, .one, .zero, .stay, .stay⟩,
  ⟨3, .one, .zero, .right, .right⟩,
  ⟨3, .zero, .blank, .stay, .stay⟩,
  ⟨3, .zero, .one, .left, .right⟩,
  ⟨1, .zero, .blank, .stay, .stay⟩,
  ⟨0, .one, .zero, .right, .stay⟩,
  ⟨2, .zero, .one, .right, .right⟩,
  ⟨0, .blank, .zero, .left, .right⟩,
  ⟨4, .one, .zero, .stay, .right⟩,
  ⟨1, .blank, .blank, .left, .right⟩,
  ⟨2, .zero, .zero, .left, .right⟩,
  ⟨0, .one, .blank, .right, .left⟩,
  ⟨5, .blank, .zero, .stay, .right⟩,
  ⟨5, .zero, .one, .stay, .left⟩,
  ⟨0, .zero, .blank, .left, .right⟩,
  ⟨0, .zero, .one, .left, .right⟩,
  ⟨3, .zero, .blank, .left, .stay⟩,
  ⟨0, .one, .one, .stay, .right⟩,
  ⟨4, .one, .zero, .stay, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
