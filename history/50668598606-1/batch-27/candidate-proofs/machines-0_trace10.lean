import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨0, .zero, .zero, .right, .left⟩,
  ⟨4, .blank, .zero, .stay, .stay⟩,
  ⟨0, .zero, .zero, .stay, .right⟩,
  ⟨3, .blank, .one, .right, .stay⟩,
  ⟨5, .zero, .one, .left, .stay⟩,
  ⟨2, .blank, .blank, .stay, .left⟩,
  ⟨5, .one, .zero, .left, .stay⟩,
  ⟨3, .zero, .blank, .right, .left⟩,
  ⟨4, .blank, .one, .left, .left⟩,
  ⟨5, .blank, .blank, .left, .left⟩,
  ⟨3, .zero, .blank, .left, .stay⟩,
  ⟨0, .one, .blank, .stay, .stay⟩,
  ⟨3, .zero, .one, .right, .left⟩,
  ⟨5, .one, .one, .left, .left⟩,
  ⟨1, .blank, .blank, .left, .left⟩,
  ⟨0, .one, .blank, .right, .right⟩,
  ⟨2, .one, .zero, .left, .right⟩,
  ⟨2, .blank, .zero, .left, .right⟩,
  ⟨2, .zero, .zero, .stay, .left⟩,
  ⟨5, .zero, .one, .stay, .stay⟩,
  ⟨5, .blank, .zero, .stay, .right⟩,
  ⟨5, .blank, .zero, .right, .right⟩,
  ⟨1, .zero, .zero, .right, .right⟩,
  ⟨4, .blank, .one, .left, .left⟩,
  ⟨3, .blank, .one, .stay, .right⟩,
  ⟨4, .zero, .zero, .right, .right⟩,
  ⟨3, .blank, .one, .stay, .left⟩,
  ⟨0, .blank, .zero, .stay, .stay⟩,
  ⟨5, .blank, .zero, .stay, .stay⟩,
  ⟨3, .one, .zero, .left, .right⟩,
  ⟨3, .blank, .one, .right, .right⟩,
  ⟨2, .blank, .blank, .left, .left⟩,
  ⟨3, .zero, .blank, .right, .left⟩,
  ⟨5, .zero, .zero, .left, .left⟩,
  ⟨4, .zero, .one, .stay, .left⟩,
  ⟨0, .blank, .blank, .right, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
