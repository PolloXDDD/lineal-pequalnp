import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨4, .blank, .zero, .left, .left⟩,
  ⟨0, .one, .one, .stay, .left⟩,
  ⟨3, .blank, .blank, .stay, .left⟩,
  ⟨5, .blank, .blank, .left, .left⟩,
  ⟨4, .zero, .one, .stay, .left⟩,
  ⟨0, .one, .one, .stay, .left⟩,
  ⟨2, .zero, .blank, .stay, .stay⟩,
  ⟨5, .zero, .blank, .right, .stay⟩,
  ⟨2, .blank, .zero, .stay, .stay⟩,
  ⟨0, .one, .blank, .stay, .right⟩,
  ⟨2, .blank, .one, .right, .left⟩,
  ⟨3, .zero, .zero, .stay, .left⟩,
  ⟨3, .one, .zero, .right, .right⟩,
  ⟨3, .one, .blank, .stay, .right⟩,
  ⟨1, .blank, .zero, .stay, .right⟩,
  ⟨0, .zero, .one, .left, .stay⟩,
  ⟨5, .zero, .zero, .left, .stay⟩,
  ⟨4, .zero, .one, .stay, .left⟩,
  ⟨2, .blank, .one, .right, .right⟩,
  ⟨0, .blank, .one, .left, .left⟩,
  ⟨3, .zero, .one, .right, .left⟩,
  ⟨3, .blank, .one, .stay, .right⟩,
  ⟨5, .zero, .zero, .left, .right⟩,
  ⟨2, .zero, .zero, .right, .right⟩,
  ⟨2, .blank, .zero, .right, .right⟩,
  ⟨4, .zero, .zero, .stay, .left⟩,
  ⟨1, .one, .one, .left, .stay⟩,
  ⟨5, .one, .one, .stay, .left⟩,
  ⟨1, .one, .blank, .stay, .right⟩,
  ⟨0, .blank, .one, .left, .stay⟩,
  ⟨3, .one, .blank, .left, .stay⟩,
  ⟨5, .zero, .blank, .right, .right⟩,
  ⟨0, .zero, .one, .left, .right⟩,
  ⟨1, .one, .blank, .left, .left⟩,
  ⟨2, .one, .one, .right, .right⟩,
  ⟨1, .one, .zero, .stay, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
