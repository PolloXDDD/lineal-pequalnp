import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨4, .zero, .blank, .right, .right⟩,
  ⟨0, .one, .blank, .right, .left⟩,
  ⟨1, .zero, .blank, .right, .stay⟩,
  ⟨3, .zero, .zero, .left, .right⟩,
  ⟨0, .zero, .blank, .right, .right⟩,
  ⟨4, .zero, .one, .left, .stay⟩,
  ⟨3, .one, .zero, .stay, .stay⟩,
  ⟨5, .zero, .zero, .left, .right⟩,
  ⟨4, .one, .blank, .stay, .stay⟩,
  ⟨4, .zero, .zero, .stay, .right⟩,
  ⟨0, .zero, .blank, .left, .right⟩,
  ⟨5, .one, .zero, .left, .right⟩,
  ⟨4, .zero, .zero, .stay, .left⟩,
  ⟨2, .blank, .zero, .stay, .stay⟩,
  ⟨0, .one, .zero, .left, .right⟩,
  ⟨5, .zero, .zero, .right, .stay⟩,
  ⟨5, .zero, .zero, .stay, .stay⟩,
  ⟨1, .zero, .one, .left, .right⟩,
  ⟨5, .blank, .blank, .right, .left⟩,
  ⟨1, .one, .zero, .right, .right⟩,
  ⟨5, .blank, .blank, .left, .right⟩,
  ⟨4, .zero, .one, .right, .left⟩,
  ⟨5, .blank, .zero, .stay, .right⟩,
  ⟨2, .one, .one, .left, .right⟩,
  ⟨0, .blank, .zero, .left, .right⟩,
  ⟨5, .one, .one, .right, .right⟩,
  ⟨3, .zero, .blank, .left, .left⟩,
  ⟨1, .zero, .blank, .stay, .right⟩,
  ⟨4, .one, .one, .right, .stay⟩,
  ⟨3, .one, .one, .stay, .left⟩,
  ⟨0, .one, .one, .right, .right⟩,
  ⟨3, .zero, .one, .stay, .right⟩,
  ⟨5, .zero, .zero, .stay, .stay⟩,
  ⟨4, .one, .zero, .right, .right⟩,
  ⟨3, .zero, .one, .stay, .right⟩,
  ⟨3, .zero, .zero, .stay, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
