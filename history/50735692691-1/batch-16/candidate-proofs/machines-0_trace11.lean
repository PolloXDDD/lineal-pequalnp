import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨2, .blank, .zero, .stay, .right⟩,
  ⟨4, .zero, .zero, .left, .right⟩,
  ⟨5, .zero, .blank, .stay, .right⟩,
  ⟨3, .blank, .blank, .right, .left⟩,
  ⟨6, .zero, .one, .left, .right⟩,
  ⟨0, .one, .blank, .left, .right⟩,
  ⟨2, .zero, .blank, .stay, .right⟩,
  ⟨2, .zero, .zero, .stay, .left⟩,
  ⟨0, .zero, .one, .left, .stay⟩,
  ⟨0, .blank, .zero, .stay, .left⟩,
  ⟨4, .zero, .zero, .left, .left⟩,
  ⟨1, .one, .one, .right, .right⟩,
  ⟨5, .blank, .one, .left, .left⟩,
  ⟨2, .zero, .zero, .right, .stay⟩,
  ⟨2, .zero, .zero, .stay, .right⟩,
  ⟨0, .blank, .zero, .right, .right⟩,
  ⟨0, .blank, .zero, .right, .left⟩,
  ⟨0, .blank, .blank, .right, .stay⟩,
  ⟨6, .one, .blank, .left, .stay⟩,
  ⟨0, .one, .blank, .right, .right⟩,
  ⟨5, .one, .one, .stay, .stay⟩,
  ⟨3, .zero, .blank, .left, .stay⟩,
  ⟨3, .zero, .one, .left, .stay⟩,
  ⟨1, .zero, .one, .stay, .right⟩,
  ⟨0, .blank, .zero, .stay, .left⟩,
  ⟨4, .one, .zero, .right, .stay⟩,
  ⟨0, .one, .zero, .stay, .left⟩,
  ⟨3, .one, .blank, .right, .right⟩,
  ⟨5, .blank, .blank, .stay, .right⟩,
  ⟨6, .blank, .blank, .left, .stay⟩,
  ⟨5, .blank, .zero, .stay, .stay⟩,
  ⟨6, .one, .zero, .right, .stay⟩,
  ⟨6, .zero, .zero, .left, .left⟩,
  ⟨5, .zero, .zero, .stay, .left⟩,
  ⟨1, .one, .blank, .stay, .right⟩,
  ⟨3, .zero, .one, .right, .left⟩,
  ⟨4, .one, .zero, .stay, .stay⟩,
  ⟨6, .blank, .zero, .right, .stay⟩,
  ⟨2, .one, .zero, .right, .left⟩,
  ⟨1, .blank, .blank, .left, .right⟩,
  ⟨6, .zero, .one, .left, .left⟩,
  ⟨3, .zero, .blank, .stay, .right⟩,
  ⟨3, .blank, .blank, .left, .left⟩,
  ⟨2, .one, .zero, .left, .left⟩,
  ⟨6, .zero, .zero, .left, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
