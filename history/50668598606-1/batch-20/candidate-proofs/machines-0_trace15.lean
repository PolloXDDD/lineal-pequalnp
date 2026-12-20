import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨3, .blank, .one, .right, .left⟩,
  ⟨6, .blank, .one, .stay, .left⟩,
  ⟨6, .blank, .blank, .left, .right⟩,
  ⟨1, .one, .blank, .left, .right⟩,
  ⟨1, .one, .blank, .right, .left⟩,
  ⟨0, .one, .blank, .left, .stay⟩,
  ⟨0, .one, .zero, .stay, .left⟩,
  ⟨2, .blank, .one, .right, .left⟩,
  ⟨3, .blank, .one, .left, .stay⟩,
  ⟨4, .blank, .zero, .right, .right⟩,
  ⟨0, .zero, .blank, .right, .stay⟩,
  ⟨2, .zero, .blank, .stay, .right⟩,
  ⟨5, .one, .blank, .left, .stay⟩,
  ⟨3, .zero, .zero, .stay, .left⟩,
  ⟨6, .one, .blank, .right, .right⟩,
  ⟨4, .one, .zero, .left, .stay⟩,
  ⟨4, .blank, .blank, .left, .left⟩,
  ⟨4, .zero, .zero, .stay, .stay⟩,
  ⟨3, .zero, .one, .left, .right⟩,
  ⟨6, .zero, .blank, .right, .stay⟩,
  ⟨0, .zero, .one, .right, .left⟩,
  ⟨4, .blank, .zero, .left, .left⟩,
  ⟨3, .one, .blank, .left, .stay⟩,
  ⟨2, .zero, .one, .stay, .stay⟩,
  ⟨1, .blank, .one, .right, .right⟩,
  ⟨1, .blank, .blank, .right, .right⟩,
  ⟨4, .one, .zero, .left, .left⟩,
  ⟨0, .one, .one, .right, .left⟩,
  ⟨2, .zero, .blank, .left, .right⟩,
  ⟨6, .one, .one, .left, .left⟩,
  ⟨3, .blank, .zero, .left, .left⟩,
  ⟨6, .blank, .one, .right, .stay⟩,
  ⟨1, .one, .zero, .stay, .right⟩,
  ⟨1, .one, .zero, .right, .right⟩,
  ⟨3, .one, .one, .stay, .stay⟩,
  ⟨0, .one, .one, .stay, .right⟩,
  ⟨2, .blank, .zero, .left, .stay⟩,
  ⟨0, .blank, .one, .left, .right⟩,
  ⟨6, .zero, .one, .left, .right⟩,
  ⟨6, .blank, .blank, .right, .left⟩,
  ⟨0, .blank, .blank, .right, .left⟩,
  ⟨0, .zero, .blank, .right, .left⟩,
  ⟨5, .one, .zero, .right, .left⟩,
  ⟨3, .blank, .blank, .left, .left⟩,
  ⟨1, .zero, .zero, .right, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
