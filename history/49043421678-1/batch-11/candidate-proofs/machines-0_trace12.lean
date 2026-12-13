import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨2, .zero, .blank, .right, .stay⟩,
  ⟨3, .one, .zero, .stay, .right⟩,
  ⟨3, .zero, .one, .stay, .left⟩,
  ⟨2, .one, .one, .right, .stay⟩,
  ⟨5, .one, .one, .right, .stay⟩,
  ⟨0, .blank, .zero, .right, .left⟩,
  ⟨2, .one, .blank, .right, .left⟩,
  ⟨4, .blank, .zero, .right, .stay⟩,
  ⟨5, .one, .blank, .left, .left⟩,
  ⟨1, .zero, .blank, .stay, .left⟩,
  ⟨0, .zero, .one, .left, .right⟩,
  ⟨0, .one, .zero, .left, .right⟩,
  ⟨6, .blank, .zero, .right, .right⟩,
  ⟨0, .zero, .blank, .right, .left⟩,
  ⟨3, .one, .one, .right, .stay⟩,
  ⟨5, .zero, .one, .left, .left⟩,
  ⟨0, .blank, .one, .stay, .left⟩,
  ⟨5, .one, .blank, .left, .left⟩,
  ⟨2, .zero, .zero, .stay, .right⟩,
  ⟨2, .one, .one, .stay, .stay⟩,
  ⟨3, .blank, .one, .stay, .left⟩,
  ⟨2, .zero, .zero, .stay, .stay⟩,
  ⟨2, .one, .blank, .right, .stay⟩,
  ⟨0, .zero, .zero, .stay, .left⟩,
  ⟨3, .blank, .blank, .stay, .stay⟩,
  ⟨3, .blank, .zero, .stay, .right⟩,
  ⟨0, .blank, .zero, .right, .right⟩,
  ⟨2, .blank, .one, .stay, .right⟩,
  ⟨5, .blank, .one, .stay, .right⟩,
  ⟨5, .one, .one, .right, .right⟩,
  ⟨3, .one, .one, .stay, .stay⟩,
  ⟨6, .zero, .one, .left, .stay⟩,
  ⟨6, .one, .blank, .left, .left⟩,
  ⟨3, .zero, .blank, .left, .left⟩,
  ⟨0, .one, .one, .left, .left⟩,
  ⟨1, .one, .blank, .stay, .right⟩,
  ⟨6, .zero, .blank, .stay, .stay⟩,
  ⟨0, .one, .one, .right, .stay⟩,
  ⟨4, .blank, .zero, .stay, .right⟩,
  ⟨5, .one, .one, .right, .left⟩,
  ⟨2, .blank, .one, .right, .stay⟩,
  ⟨5, .zero, .one, .stay, .left⟩,
  ⟨4, .one, .zero, .right, .stay⟩,
  ⟨1, .zero, .blank, .right, .left⟩,
  ⟨6, .one, .blank, .stay, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
