import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨1, .one, .zero, .right, .stay⟩,
  ⟨0, .blank, .one, .right, .right⟩,
  ⟨0, .one, .blank, .left, .stay⟩,
  ⟨2, .one, .one, .right, .stay⟩,
  ⟨0, .zero, .blank, .left, .stay⟩,
  ⟨0, .blank, .blank, .stay, .left⟩,
  ⟨1, .blank, .blank, .right, .stay⟩,
  ⟨3, .zero, .zero, .stay, .stay⟩,
  ⟨5, .blank, .zero, .stay, .right⟩,
  ⟨1, .zero, .blank, .stay, .stay⟩,
  ⟨2, .blank, .blank, .left, .right⟩,
  ⟨3, .zero, .one, .stay, .stay⟩,
  ⟨2, .blank, .one, .stay, .stay⟩,
  ⟨5, .blank, .zero, .left, .left⟩,
  ⟨2, .zero, .zero, .left, .left⟩,
  ⟨2, .one, .blank, .stay, .right⟩,
  ⟨0, .blank, .one, .stay, .left⟩,
  ⟨1, .blank, .zero, .left, .stay⟩,
  ⟨6, .one, .one, .stay, .stay⟩,
  ⟨2, .blank, .blank, .right, .stay⟩,
  ⟨3, .one, .zero, .left, .stay⟩,
  ⟨2, .blank, .zero, .left, .right⟩,
  ⟨5, .zero, .blank, .left, .left⟩,
  ⟨4, .one, .one, .right, .left⟩,
  ⟨1, .blank, .one, .left, .right⟩,
  ⟨4, .blank, .one, .stay, .left⟩,
  ⟨3, .blank, .blank, .left, .stay⟩,
  ⟨5, .one, .blank, .left, .stay⟩,
  ⟨1, .blank, .blank, .left, .stay⟩,
  ⟨4, .blank, .one, .stay, .stay⟩,
  ⟨0, .one, .blank, .left, .stay⟩,
  ⟨3, .one, .zero, .left, .left⟩,
  ⟨1, .zero, .one, .stay, .left⟩,
  ⟨3, .blank, .one, .stay, .right⟩,
  ⟨6, .zero, .one, .stay, .right⟩,
  ⟨1, .one, .one, .left, .left⟩,
  ⟨3, .zero, .one, .stay, .right⟩,
  ⟨1, .blank, .one, .stay, .right⟩,
  ⟨2, .one, .blank, .left, .stay⟩,
  ⟨0, .one, .one, .stay, .stay⟩,
  ⟨5, .one, .blank, .left, .stay⟩,
  ⟨1, .one, .one, .right, .left⟩,
  ⟨3, .zero, .one, .left, .right⟩,
  ⟨3, .zero, .zero, .right, .stay⟩,
  ⟨6, .one, .zero, .stay, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
