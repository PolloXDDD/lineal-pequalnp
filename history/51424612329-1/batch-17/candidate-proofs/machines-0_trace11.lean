import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨3, .zero, .one, .left, .right⟩,
  ⟨3, .zero, .zero, .right, .right⟩,
  ⟨4, .one, .one, .left, .left⟩,
  ⟨6, .zero, .one, .left, .stay⟩,
  ⟨4, .one, .blank, .left, .stay⟩,
  ⟨0, .zero, .zero, .stay, .left⟩,
  ⟨4, .one, .blank, .right, .right⟩,
  ⟨2, .blank, .zero, .right, .right⟩,
  ⟨1, .blank, .one, .left, .left⟩,
  ⟨4, .blank, .zero, .left, .stay⟩,
  ⟨3, .one, .zero, .right, .stay⟩,
  ⟨0, .blank, .one, .left, .left⟩,
  ⟨6, .blank, .blank, .stay, .left⟩,
  ⟨2, .blank, .one, .left, .left⟩,
  ⟨1, .zero, .one, .right, .right⟩,
  ⟨1, .zero, .zero, .right, .stay⟩,
  ⟨0, .zero, .blank, .stay, .stay⟩,
  ⟨3, .blank, .zero, .left, .left⟩,
  ⟨3, .zero, .one, .left, .stay⟩,
  ⟨5, .blank, .blank, .right, .left⟩,
  ⟨2, .zero, .blank, .left, .right⟩,
  ⟨3, .one, .blank, .stay, .stay⟩,
  ⟨2, .blank, .one, .right, .left⟩,
  ⟨0, .one, .zero, .left, .stay⟩,
  ⟨0, .blank, .zero, .right, .stay⟩,
  ⟨1, .zero, .zero, .right, .right⟩,
  ⟨1, .zero, .zero, .right, .left⟩,
  ⟨5, .blank, .zero, .stay, .right⟩,
  ⟨6, .blank, .blank, .stay, .left⟩,
  ⟨0, .blank, .blank, .left, .left⟩,
  ⟨3, .zero, .blank, .right, .left⟩,
  ⟨4, .zero, .blank, .right, .right⟩,
  ⟨4, .blank, .blank, .left, .right⟩,
  ⟨1, .zero, .zero, .left, .left⟩,
  ⟨3, .zero, .zero, .stay, .right⟩,
  ⟨5, .zero, .blank, .left, .left⟩,
  ⟨5, .one, .one, .left, .right⟩,
  ⟨0, .one, .zero, .left, .left⟩,
  ⟨2, .zero, .zero, .stay, .stay⟩,
  ⟨3, .one, .zero, .left, .left⟩,
  ⟨1, .zero, .blank, .stay, .left⟩,
  ⟨2, .blank, .blank, .right, .left⟩,
  ⟨3, .zero, .blank, .right, .left⟩,
  ⟨3, .zero, .zero, .right, .stay⟩,
  ⟨5, .one, .one, .right, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
