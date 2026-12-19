import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨2, .one, .one, .stay, .left⟩,
  ⟨2, .one, .blank, .right, .stay⟩,
  ⟨4, .blank, .blank, .right, .right⟩,
  ⟨2, .one, .zero, .stay, .right⟩,
  ⟨4, .one, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .right⟩,
  ⟨6, .blank, .zero, .left, .right⟩,
  ⟨5, .one, .one, .left, .stay⟩,
  ⟨3, .one, .zero, .stay, .stay⟩,
  ⟨0, .one, .one, .stay, .left⟩,
  ⟨2, .zero, .blank, .stay, .right⟩,
  ⟨3, .one, .zero, .stay, .right⟩,
  ⟨2, .blank, .blank, .stay, .right⟩,
  ⟨5, .blank, .one, .stay, .left⟩,
  ⟨0, .blank, .one, .stay, .left⟩,
  ⟨0, .blank, .blank, .left, .right⟩,
  ⟨2, .one, .one, .left, .right⟩,
  ⟨2, .one, .blank, .right, .right⟩,
  ⟨6, .one, .one, .stay, .left⟩,
  ⟨2, .one, .blank, .right, .left⟩,
  ⟨4, .one, .zero, .right, .left⟩,
  ⟨6, .one, .blank, .stay, .right⟩,
  ⟨1, .blank, .blank, .left, .left⟩,
  ⟨6, .blank, .zero, .right, .right⟩,
  ⟨0, .zero, .blank, .left, .stay⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨6, .one, .blank, .stay, .left⟩,
  ⟨3, .one, .blank, .stay, .left⟩,
  ⟨4, .one, .one, .left, .right⟩,
  ⟨2, .zero, .one, .stay, .left⟩,
  ⟨5, .one, .one, .stay, .right⟩,
  ⟨3, .one, .zero, .left, .right⟩,
  ⟨0, .blank, .one, .right, .stay⟩,
  ⟨4, .one, .one, .right, .left⟩,
  ⟨6, .blank, .zero, .left, .left⟩,
  ⟨4, .one, .blank, .left, .left⟩,
  ⟨6, .zero, .blank, .left, .right⟩,
  ⟨1, .blank, .blank, .left, .left⟩,
  ⟨0, .one, .one, .stay, .right⟩,
  ⟨3, .zero, .one, .right, .right⟩,
  ⟨3, .zero, .one, .left, .left⟩,
  ⟨6, .zero, .one, .right, .right⟩,
  ⟨3, .one, .blank, .right, .stay⟩,
  ⟨6, .one, .blank, .left, .stay⟩,
  ⟨2, .zero, .blank, .right, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
