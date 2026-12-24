import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨1, .blank, .one, .stay, .left⟩,
  ⟨5, .zero, .one, .left, .right⟩,
  ⟨1, .one, .one, .left, .right⟩,
  ⟨3, .zero, .blank, .left, .left⟩,
  ⟨0, .one, .one, .left, .right⟩,
  ⟨5, .one, .zero, .left, .stay⟩,
  ⟨5, .blank, .one, .stay, .right⟩,
  ⟨4, .one, .one, .left, .stay⟩,
  ⟨3, .one, .blank, .stay, .left⟩,
  ⟨1, .one, .blank, .right, .right⟩,
  ⟨2, .blank, .blank, .left, .left⟩,
  ⟨5, .zero, .blank, .left, .left⟩,
  ⟨3, .zero, .one, .stay, .left⟩,
  ⟨3, .blank, .one, .stay, .stay⟩,
  ⟨2, .blank, .one, .stay, .left⟩,
  ⟨5, .zero, .one, .stay, .left⟩,
  ⟨4, .one, .blank, .left, .right⟩,
  ⟨5, .zero, .zero, .stay, .right⟩,
  ⟨5, .zero, .blank, .right, .right⟩,
  ⟨3, .blank, .zero, .left, .stay⟩,
  ⟨3, .blank, .one, .right, .stay⟩,
  ⟨4, .zero, .zero, .left, .stay⟩,
  ⟨3, .one, .zero, .left, .left⟩,
  ⟨2, .zero, .zero, .left, .right⟩,
  ⟨0, .zero, .zero, .left, .stay⟩,
  ⟨0, .one, .one, .stay, .left⟩,
  ⟨5, .blank, .blank, .right, .left⟩,
  ⟨0, .zero, .one, .left, .right⟩,
  ⟨1, .zero, .zero, .stay, .left⟩,
  ⟨2, .blank, .one, .right, .stay⟩,
  ⟨3, .one, .zero, .right, .stay⟩,
  ⟨2, .blank, .zero, .left, .right⟩,
  ⟨2, .blank, .one, .right, .left⟩,
  ⟨5, .one, .zero, .right, .right⟩,
  ⟨4, .one, .one, .left, .stay⟩,
  ⟨4, .zero, .blank, .left, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
