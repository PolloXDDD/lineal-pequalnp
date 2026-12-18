import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨3, .zero, .one, .left, .left⟩,
  ⟨5, .blank, .blank, .stay, .stay⟩,
  ⟨0, .blank, .zero, .left, .right⟩,
  ⟨1, .one, .blank, .right, .stay⟩,
  ⟨1, .one, .blank, .right, .left⟩,
  ⟨5, .zero, .one, .left, .right⟩,
  ⟨2, .blank, .blank, .stay, .stay⟩,
  ⟨0, .one, .zero, .stay, .stay⟩,
  ⟨2, .zero, .blank, .left, .left⟩,
  ⟨3, .zero, .zero, .left, .left⟩,
  ⟨6, .zero, .one, .left, .stay⟩,
  ⟨5, .one, .zero, .left, .right⟩,
  ⟨2, .zero, .one, .left, .left⟩,
  ⟨3, .zero, .zero, .left, .stay⟩,
  ⟨1, .zero, .zero, .right, .left⟩,
  ⟨5, .one, .one, .stay, .right⟩,
  ⟨3, .blank, .zero, .left, .stay⟩,
  ⟨5, .zero, .blank, .left, .left⟩,
  ⟨2, .one, .one, .left, .stay⟩,
  ⟨3, .zero, .one, .right, .left⟩,
  ⟨0, .zero, .one, .left, .left⟩,
  ⟨3, .blank, .zero, .left, .right⟩,
  ⟨5, .blank, .blank, .left, .stay⟩,
  ⟨3, .one, .one, .left, .stay⟩,
  ⟨4, .zero, .zero, .stay, .left⟩,
  ⟨4, .blank, .zero, .right, .right⟩,
  ⟨3, .blank, .one, .stay, .stay⟩,
  ⟨0, .zero, .one, .right, .right⟩,
  ⟨2, .zero, .zero, .stay, .stay⟩,
  ⟨4, .one, .blank, .left, .left⟩,
  ⟨4, .blank, .zero, .stay, .right⟩,
  ⟨6, .blank, .blank, .stay, .left⟩,
  ⟨2, .zero, .blank, .left, .stay⟩,
  ⟨3, .one, .zero, .stay, .left⟩,
  ⟨6, .one, .blank, .stay, .stay⟩,
  ⟨5, .one, .one, .right, .right⟩,
  ⟨3, .blank, .zero, .right, .right⟩,
  ⟨6, .blank, .one, .left, .right⟩,
  ⟨0, .blank, .blank, .left, .right⟩,
  ⟨6, .zero, .one, .stay, .stay⟩,
  ⟨0, .one, .zero, .left, .right⟩,
  ⟨0, .blank, .zero, .left, .right⟩,
  ⟨2, .zero, .zero, .right, .left⟩,
  ⟨6, .blank, .zero, .stay, .left⟩,
  ⟨5, .zero, .blank, .left, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
