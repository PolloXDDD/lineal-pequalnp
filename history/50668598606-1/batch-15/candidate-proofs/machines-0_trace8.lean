import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨3, .blank, .zero, .right, .left⟩,
  ⟨2, .zero, .blank, .left, .right⟩,
  ⟨5, .zero, .blank, .left, .right⟩,
  ⟨3, .one, .one, .left, .stay⟩,
  ⟨0, .blank, .one, .left, .left⟩,
  ⟨0, .one, .blank, .right, .right⟩,
  ⟨6, .blank, .blank, .right, .stay⟩,
  ⟨2, .zero, .blank, .left, .stay⟩,
  ⟨1, .zero, .zero, .left, .stay⟩,
  ⟨0, .blank, .one, .stay, .right⟩,
  ⟨2, .zero, .zero, .stay, .right⟩,
  ⟨2, .one, .zero, .stay, .stay⟩,
  ⟨4, .zero, .one, .right, .left⟩,
  ⟨5, .one, .zero, .right, .right⟩,
  ⟨0, .blank, .one, .right, .stay⟩,
  ⟨2, .zero, .one, .left, .stay⟩,
  ⟨6, .blank, .blank, .stay, .left⟩,
  ⟨3, .one, .zero, .stay, .stay⟩,
  ⟨5, .zero, .zero, .left, .stay⟩,
  ⟨1, .one, .one, .right, .stay⟩,
  ⟨0, .one, .zero, .right, .left⟩,
  ⟨6, .one, .blank, .right, .left⟩,
  ⟨4, .blank, .one, .stay, .right⟩,
  ⟨0, .blank, .zero, .left, .stay⟩,
  ⟨6, .one, .blank, .stay, .left⟩,
  ⟨3, .blank, .blank, .stay, .left⟩,
  ⟨3, .blank, .one, .left, .left⟩,
  ⟨5, .one, .zero, .right, .stay⟩,
  ⟨6, .blank, .blank, .left, .right⟩,
  ⟨5, .blank, .blank, .right, .right⟩,
  ⟨0, .one, .blank, .right, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨5, .blank, .blank, .left, .right⟩,
  ⟨2, .one, .blank, .stay, .right⟩,
  ⟨5, .one, .one, .left, .stay⟩,
  ⟨4, .one, .one, .left, .stay⟩,
  ⟨0, .blank, .zero, .stay, .right⟩,
  ⟨1, .one, .one, .stay, .right⟩,
  ⟨2, .one, .zero, .right, .right⟩,
  ⟨3, .one, .zero, .left, .left⟩,
  ⟨3, .zero, .zero, .right, .left⟩,
  ⟨1, .one, .blank, .stay, .right⟩,
  ⟨3, .zero, .one, .left, .right⟩,
  ⟨0, .blank, .zero, .right, .stay⟩,
  ⟨6, .zero, .zero, .right, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
