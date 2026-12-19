import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨5, .zero, .blank, .right, .left⟩,
  ⟨3, .zero, .zero, .right, .left⟩,
  ⟨3, .one, .one, .right, .left⟩,
  ⟨5, .zero, .zero, .stay, .right⟩,
  ⟨0, .blank, .blank, .stay, .stay⟩,
  ⟨0, .blank, .blank, .left, .left⟩,
  ⟨0, .blank, .one, .right, .right⟩,
  ⟨0, .blank, .blank, .stay, .left⟩,
  ⟨3, .one, .one, .right, .left⟩,
  ⟨2, .one, .blank, .stay, .left⟩,
  ⟨0, .blank, .blank, .stay, .stay⟩,
  ⟨5, .one, .zero, .left, .left⟩,
  ⟨5, .one, .zero, .left, .left⟩,
  ⟨6, .zero, .one, .left, .right⟩,
  ⟨2, .blank, .zero, .stay, .right⟩,
  ⟨6, .zero, .zero, .left, .right⟩,
  ⟨6, .one, .blank, .right, .stay⟩,
  ⟨0, .one, .blank, .left, .stay⟩,
  ⟨5, .one, .one, .left, .right⟩,
  ⟨5, .zero, .one, .right, .left⟩,
  ⟨2, .one, .one, .left, .right⟩,
  ⟨3, .zero, .zero, .stay, .right⟩,
  ⟨5, .blank, .blank, .left, .right⟩,
  ⟨6, .zero, .one, .stay, .stay⟩,
  ⟨3, .one, .one, .stay, .left⟩,
  ⟨0, .one, .zero, .right, .stay⟩,
  ⟨3, .one, .zero, .stay, .left⟩,
  ⟨0, .blank, .one, .stay, .right⟩,
  ⟨3, .blank, .blank, .left, .right⟩,
  ⟨2, .blank, .one, .right, .left⟩,
  ⟨1, .one, .blank, .stay, .right⟩,
  ⟨5, .one, .blank, .left, .right⟩,
  ⟨4, .one, .zero, .stay, .stay⟩,
  ⟨5, .zero, .zero, .right, .stay⟩,
  ⟨2, .zero, .blank, .stay, .left⟩,
  ⟨0, .one, .one, .right, .stay⟩,
  ⟨4, .blank, .zero, .stay, .right⟩,
  ⟨4, .zero, .blank, .left, .left⟩,
  ⟨3, .blank, .blank, .right, .stay⟩,
  ⟨6, .zero, .zero, .stay, .stay⟩,
  ⟨3, .zero, .one, .right, .right⟩,
  ⟨5, .one, .one, .right, .left⟩,
  ⟨6, .one, .zero, .left, .stay⟩,
  ⟨4, .zero, .one, .stay, .right⟩,
  ⟨0, .blank, .zero, .stay, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
