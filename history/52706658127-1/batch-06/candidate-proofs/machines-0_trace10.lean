import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨4, .one, .one, .stay, .stay⟩,
  ⟨2, .one, .zero, .right, .left⟩,
  ⟨2, .one, .blank, .stay, .left⟩,
  ⟨3, .blank, .zero, .left, .right⟩,
  ⟨3, .zero, .blank, .right, .right⟩,
  ⟨5, .one, .one, .left, .right⟩,
  ⟨3, .one, .one, .right, .stay⟩,
  ⟨1, .one, .blank, .right, .stay⟩,
  ⟨3, .blank, .blank, .stay, .left⟩,
  ⟨1, .blank, .zero, .stay, .right⟩,
  ⟨2, .zero, .zero, .stay, .left⟩,
  ⟨3, .blank, .one, .right, .stay⟩,
  ⟨4, .blank, .one, .left, .stay⟩,
  ⟨0, .blank, .zero, .left, .right⟩,
  ⟨4, .blank, .blank, .left, .stay⟩,
  ⟨5, .blank, .one, .left, .right⟩,
  ⟨1, .blank, .one, .right, .right⟩,
  ⟨0, .blank, .one, .left, .left⟩,
  ⟨4, .one, .blank, .stay, .right⟩,
  ⟨5, .zero, .one, .left, .left⟩,
  ⟨1, .zero, .zero, .right, .left⟩,
  ⟨3, .blank, .zero, .right, .right⟩,
  ⟨1, .blank, .one, .right, .right⟩,
  ⟨1, .one, .one, .right, .right⟩,
  ⟨4, .blank, .blank, .right, .right⟩,
  ⟨2, .one, .zero, .right, .stay⟩,
  ⟨3, .one, .one, .left, .stay⟩,
  ⟨2, .blank, .one, .right, .left⟩,
  ⟨6, .zero, .one, .stay, .stay⟩,
  ⟨3, .blank, .blank, .stay, .right⟩,
  ⟨1, .blank, .zero, .stay, .left⟩,
  ⟨2, .blank, .one, .right, .left⟩,
  ⟨1, .one, .zero, .stay, .left⟩,
  ⟨6, .blank, .one, .right, .stay⟩,
  ⟨4, .zero, .one, .right, .left⟩,
  ⟨0, .one, .one, .right, .left⟩,
  ⟨5, .blank, .zero, .stay, .right⟩,
  ⟨0, .blank, .blank, .stay, .right⟩,
  ⟨3, .zero, .blank, .stay, .left⟩,
  ⟨3, .one, .one, .left, .right⟩,
  ⟨3, .zero, .zero, .right, .stay⟩,
  ⟨4, .blank, .one, .right, .right⟩,
  ⟨0, .zero, .one, .stay, .left⟩,
  ⟨0, .one, .zero, .left, .left⟩,
  ⟨0, .one, .zero, .stay, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
