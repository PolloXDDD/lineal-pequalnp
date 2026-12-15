import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨2, .blank, .zero, .stay, .stay⟩,
  ⟨6, .zero, .blank, .left, .right⟩,
  ⟨0, .one, .zero, .stay, .left⟩,
  ⟨6, .zero, .zero, .left, .left⟩,
  ⟨4, .zero, .blank, .stay, .left⟩,
  ⟨3, .one, .one, .left, .right⟩,
  ⟨5, .zero, .blank, .left, .right⟩,
  ⟨6, .blank, .one, .right, .left⟩,
  ⟨6, .zero, .blank, .right, .stay⟩,
  ⟨6, .one, .one, .right, .left⟩,
  ⟨1, .blank, .blank, .right, .left⟩,
  ⟨2, .zero, .blank, .left, .left⟩,
  ⟨5, .blank, .blank, .left, .left⟩,
  ⟨2, .one, .blank, .stay, .stay⟩,
  ⟨0, .blank, .one, .stay, .left⟩,
  ⟨4, .one, .one, .left, .stay⟩,
  ⟨5, .zero, .zero, .left, .right⟩,
  ⟨3, .zero, .zero, .left, .stay⟩,
  ⟨0, .zero, .one, .right, .right⟩,
  ⟨2, .zero, .one, .stay, .right⟩,
  ⟨3, .one, .zero, .stay, .stay⟩,
  ⟨6, .blank, .zero, .right, .left⟩,
  ⟨3, .zero, .one, .right, .right⟩,
  ⟨0, .zero, .zero, .right, .left⟩,
  ⟨6, .one, .one, .right, .left⟩,
  ⟨5, .zero, .zero, .stay, .left⟩,
  ⟨3, .one, .zero, .stay, .stay⟩,
  ⟨3, .zero, .blank, .left, .right⟩,
  ⟨0, .zero, .blank, .right, .right⟩,
  ⟨5, .one, .one, .right, .right⟩,
  ⟨0, .blank, .blank, .stay, .right⟩,
  ⟨6, .blank, .one, .stay, .stay⟩,
  ⟨0, .blank, .zero, .stay, .stay⟩,
  ⟨4, .blank, .zero, .stay, .stay⟩,
  ⟨3, .zero, .blank, .stay, .left⟩,
  ⟨3, .blank, .zero, .stay, .stay⟩,
  ⟨1, .one, .zero, .right, .right⟩,
  ⟨5, .zero, .blank, .stay, .right⟩,
  ⟨3, .blank, .blank, .right, .left⟩,
  ⟨0, .zero, .blank, .stay, .stay⟩,
  ⟨4, .one, .blank, .left, .stay⟩,
  ⟨1, .zero, .one, .left, .right⟩,
  ⟨1, .one, .zero, .right, .right⟩,
  ⟨2, .zero, .one, .left, .right⟩,
  ⟨5, .zero, .one, .right, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
