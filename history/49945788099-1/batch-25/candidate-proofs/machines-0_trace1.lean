import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨2, .blank, .blank, .left, .left⟩,
  ⟨3, .blank, .zero, .stay, .right⟩,
  ⟨0, .blank, .one, .stay, .stay⟩,
  ⟨5, .zero, .zero, .stay, .right⟩,
  ⟨2, .blank, .zero, .left, .stay⟩,
  ⟨2, .zero, .blank, .stay, .left⟩,
  ⟨6, .zero, .blank, .left, .left⟩,
  ⟨3, .one, .zero, .right, .left⟩,
  ⟨2, .zero, .one, .stay, .right⟩,
  ⟨3, .zero, .blank, .right, .right⟩,
  ⟨0, .zero, .blank, .left, .stay⟩,
  ⟨3, .zero, .blank, .left, .right⟩,
  ⟨3, .zero, .one, .stay, .left⟩,
  ⟨5, .one, .blank, .left, .right⟩,
  ⟨5, .zero, .blank, .right, .right⟩,
  ⟨6, .blank, .one, .left, .stay⟩,
  ⟨1, .blank, .one, .stay, .stay⟩,
  ⟨4, .zero, .one, .stay, .stay⟩,
  ⟨4, .zero, .one, .stay, .right⟩,
  ⟨3, .zero, .blank, .left, .right⟩,
  ⟨4, .blank, .one, .left, .stay⟩,
  ⟨2, .zero, .zero, .left, .right⟩,
  ⟨4, .zero, .zero, .left, .stay⟩,
  ⟨5, .blank, .blank, .right, .stay⟩,
  ⟨0, .zero, .zero, .left, .right⟩,
  ⟨4, .one, .one, .left, .left⟩,
  ⟨2, .zero, .zero, .right, .right⟩,
  ⟨2, .blank, .blank, .left, .stay⟩,
  ⟨3, .zero, .one, .left, .left⟩,
  ⟨0, .blank, .blank, .left, .left⟩,
  ⟨4, .blank, .blank, .left, .left⟩,
  ⟨6, .zero, .zero, .right, .right⟩,
  ⟨5, .one, .zero, .right, .left⟩,
  ⟨3, .blank, .blank, .right, .left⟩,
  ⟨3, .zero, .blank, .stay, .right⟩,
  ⟨6, .one, .one, .right, .right⟩,
  ⟨1, .zero, .zero, .left, .left⟩,
  ⟨3, .one, .one, .left, .right⟩,
  ⟨2, .zero, .blank, .right, .left⟩,
  ⟨2, .blank, .blank, .left, .right⟩,
  ⟨3, .blank, .blank, .stay, .right⟩,
  ⟨5, .blank, .zero, .left, .left⟩,
  ⟨5, .blank, .zero, .right, .stay⟩,
  ⟨5, .one, .blank, .stay, .left⟩,
  ⟨6, .blank, .blank, .stay, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
