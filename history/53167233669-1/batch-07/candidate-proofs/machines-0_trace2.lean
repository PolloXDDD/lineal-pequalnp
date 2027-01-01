import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨1, .zero, .zero, .left, .stay⟩,
  ⟨0, .zero, .blank, .right, .right⟩,
  ⟨5, .zero, .zero, .stay, .right⟩,
  ⟨0, .one, .one, .stay, .left⟩,
  ⟨5, .zero, .blank, .right, .stay⟩,
  ⟨0, .zero, .blank, .left, .right⟩,
  ⟨3, .zero, .blank, .left, .stay⟩,
  ⟨1, .one, .one, .left, .left⟩,
  ⟨4, .zero, .zero, .right, .right⟩,
  ⟨5, .one, .one, .left, .stay⟩,
  ⟨0, .zero, .zero, .stay, .left⟩,
  ⟨1, .one, .one, .stay, .left⟩,
  ⟨2, .zero, .one, .stay, .right⟩,
  ⟨5, .one, .zero, .stay, .left⟩,
  ⟨3, .blank, .one, .left, .left⟩,
  ⟨0, .zero, .one, .right, .left⟩,
  ⟨5, .blank, .zero, .stay, .right⟩,
  ⟨1, .one, .one, .left, .right⟩,
  ⟨3, .one, .zero, .right, .right⟩,
  ⟨3, .blank, .zero, .right, .stay⟩,
  ⟨3, .blank, .zero, .stay, .right⟩,
  ⟨2, .one, .one, .stay, .right⟩,
  ⟨5, .zero, .zero, .stay, .right⟩,
  ⟨2, .zero, .one, .stay, .left⟩,
  ⟨1, .one, .zero, .left, .right⟩,
  ⟨3, .one, .one, .left, .stay⟩,
  ⟨4, .one, .blank, .right, .left⟩,
  ⟨3, .blank, .zero, .right, .left⟩,
  ⟨4, .one, .blank, .stay, .right⟩,
  ⟨3, .zero, .zero, .left, .stay⟩,
  ⟨2, .one, .one, .right, .right⟩,
  ⟨1, .blank, .blank, .left, .stay⟩,
  ⟨4, .one, .zero, .stay, .right⟩,
  ⟨3, .zero, .blank, .left, .stay⟩,
  ⟨2, .blank, .blank, .stay, .left⟩,
  ⟨0, .zero, .one, .right, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
