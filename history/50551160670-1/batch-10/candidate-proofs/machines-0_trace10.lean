import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨2, .blank, .one, .right, .right⟩,
  ⟨4, .blank, .one, .left, .right⟩,
  ⟨3, .blank, .zero, .stay, .right⟩,
  ⟨3, .blank, .zero, .left, .right⟩,
  ⟨0, .blank, .one, .left, .stay⟩,
  ⟨0, .one, .one, .left, .stay⟩,
  ⟨3, .zero, .one, .left, .left⟩,
  ⟨0, .one, .one, .stay, .right⟩,
  ⟨5, .zero, .blank, .stay, .stay⟩,
  ⟨2, .one, .one, .stay, .stay⟩,
  ⟨3, .blank, .zero, .left, .left⟩,
  ⟨1, .zero, .one, .right, .right⟩,
  ⟨0, .one, .blank, .right, .right⟩,
  ⟨5, .zero, .one, .left, .stay⟩,
  ⟨0, .zero, .zero, .left, .stay⟩,
  ⟨5, .one, .blank, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨3, .one, .blank, .left, .left⟩,
  ⟨2, .zero, .zero, .stay, .right⟩,
  ⟨1, .zero, .zero, .stay, .right⟩,
  ⟨5, .one, .blank, .left, .left⟩,
  ⟨1, .blank, .one, .stay, .right⟩,
  ⟨2, .zero, .blank, .left, .stay⟩,
  ⟨0, .zero, .blank, .stay, .stay⟩,
  ⟨5, .one, .zero, .stay, .stay⟩,
  ⟨5, .blank, .one, .right, .left⟩,
  ⟨3, .blank, .zero, .stay, .right⟩,
  ⟨4, .blank, .zero, .stay, .stay⟩,
  ⟨4, .zero, .blank, .right, .stay⟩,
  ⟨2, .one, .zero, .right, .stay⟩,
  ⟨3, .one, .one, .stay, .left⟩,
  ⟨3, .blank, .blank, .right, .left⟩,
  ⟨3, .one, .blank, .right, .right⟩,
  ⟨4, .one, .blank, .right, .stay⟩,
  ⟨3, .blank, .one, .stay, .right⟩,
  ⟨0, .blank, .zero, .right, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
