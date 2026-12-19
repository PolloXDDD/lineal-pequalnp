import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨5, .blank, .one, .stay, .left⟩,
  ⟨0, .blank, .blank, .stay, .right⟩,
  ⟨1, .zero, .zero, .left, .right⟩,
  ⟨4, .blank, .blank, .stay, .left⟩,
  ⟨4, .one, .one, .stay, .right⟩,
  ⟨3, .blank, .blank, .left, .right⟩,
  ⟨4, .one, .blank, .stay, .right⟩,
  ⟨2, .zero, .one, .right, .right⟩,
  ⟨2, .zero, .one, .stay, .right⟩,
  ⟨1, .one, .zero, .stay, .right⟩,
  ⟨3, .blank, .zero, .left, .right⟩,
  ⟨3, .zero, .blank, .stay, .stay⟩,
  ⟨3, .blank, .zero, .stay, .stay⟩,
  ⟨5, .blank, .blank, .left, .right⟩,
  ⟨0, .one, .blank, .left, .left⟩,
  ⟨4, .one, .one, .right, .right⟩,
  ⟨2, .blank, .one, .right, .left⟩,
  ⟨3, .one, .zero, .right, .right⟩,
  ⟨4, .blank, .one, .right, .stay⟩,
  ⟨2, .zero, .blank, .left, .left⟩,
  ⟨5, .one, .one, .left, .left⟩,
  ⟨5, .one, .blank, .stay, .left⟩,
  ⟨1, .one, .blank, .right, .right⟩,
  ⟨3, .zero, .zero, .stay, .right⟩,
  ⟨5, .zero, .one, .left, .stay⟩,
  ⟨2, .zero, .blank, .left, .right⟩,
  ⟨3, .one, .blank, .stay, .left⟩,
  ⟨3, .one, .zero, .left, .stay⟩,
  ⟨4, .blank, .zero, .stay, .left⟩,
  ⟨0, .zero, .one, .left, .right⟩,
  ⟨3, .zero, .zero, .stay, .left⟩,
  ⟨3, .zero, .one, .stay, .left⟩,
  ⟨5, .one, .zero, .stay, .right⟩,
  ⟨3, .blank, .zero, .stay, .left⟩,
  ⟨0, .blank, .blank, .stay, .stay⟩,
  ⟨2, .zero, .blank, .stay, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
