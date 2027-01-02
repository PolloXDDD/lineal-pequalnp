import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨0, .blank, .one, .left, .left⟩,
  ⟨4, .one, .one, .left, .right⟩,
  ⟨2, .zero, .one, .stay, .right⟩,
  ⟨4, .zero, .zero, .stay, .left⟩,
  ⟨6, .zero, .one, .left, .left⟩,
  ⟨4, .zero, .blank, .stay, .right⟩,
  ⟨6, .zero, .blank, .stay, .left⟩,
  ⟨2, .blank, .blank, .left, .stay⟩,
  ⟨2, .zero, .blank, .stay, .stay⟩,
  ⟨1, .one, .zero, .stay, .stay⟩,
  ⟨0, .blank, .one, .stay, .right⟩,
  ⟨0, .zero, .blank, .stay, .left⟩,
  ⟨3, .zero, .zero, .stay, .right⟩,
  ⟨3, .one, .blank, .stay, .right⟩,
  ⟨3, .blank, .zero, .right, .left⟩,
  ⟨2, .zero, .one, .right, .right⟩,
  ⟨3, .one, .zero, .left, .left⟩,
  ⟨2, .one, .zero, .stay, .stay⟩,
  ⟨0, .one, .one, .right, .right⟩,
  ⟨0, .zero, .one, .right, .left⟩,
  ⟨4, .one, .zero, .left, .left⟩,
  ⟨1, .blank, .one, .left, .left⟩,
  ⟨6, .blank, .blank, .stay, .right⟩,
  ⟨2, .zero, .blank, .right, .stay⟩,
  ⟨0, .blank, .blank, .stay, .right⟩,
  ⟨5, .zero, .blank, .left, .left⟩,
  ⟨3, .blank, .one, .stay, .right⟩,
  ⟨6, .one, .blank, .stay, .left⟩,
  ⟨6, .blank, .zero, .left, .right⟩,
  ⟨2, .one, .zero, .left, .left⟩,
  ⟨5, .zero, .zero, .left, .stay⟩,
  ⟨0, .one, .one, .stay, .right⟩,
  ⟨6, .one, .one, .stay, .right⟩,
  ⟨0, .one, .blank, .left, .right⟩,
  ⟨3, .one, .zero, .stay, .left⟩,
  ⟨5, .one, .one, .stay, .right⟩,
  ⟨3, .one, .blank, .stay, .stay⟩,
  ⟨6, .one, .zero, .left, .right⟩,
  ⟨5, .zero, .one, .right, .right⟩,
  ⟨0, .one, .zero, .left, .right⟩,
  ⟨4, .blank, .zero, .left, .right⟩,
  ⟨4, .zero, .zero, .right, .stay⟩,
  ⟨0, .one, .one, .left, .right⟩,
  ⟨1, .one, .zero, .stay, .right⟩,
  ⟨5, .zero, .blank, .stay, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
