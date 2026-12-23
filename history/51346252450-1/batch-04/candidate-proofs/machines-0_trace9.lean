import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨6, .one, .blank, .stay, .right⟩,
  ⟨5, .one, .zero, .left, .right⟩,
  ⟨0, .one, .one, .left, .left⟩,
  ⟨6, .blank, .one, .left, .left⟩,
  ⟨6, .zero, .blank, .left, .left⟩,
  ⟨2, .blank, .one, .left, .stay⟩,
  ⟨0, .one, .blank, .stay, .left⟩,
  ⟨6, .zero, .zero, .stay, .left⟩,
  ⟨6, .zero, .blank, .right, .stay⟩,
  ⟨6, .blank, .one, .right, .stay⟩,
  ⟨6, .blank, .blank, .right, .right⟩,
  ⟨4, .zero, .blank, .right, .left⟩,
  ⟨4, .blank, .blank, .stay, .stay⟩,
  ⟨3, .blank, .zero, .left, .right⟩,
  ⟨6, .zero, .zero, .right, .left⟩,
  ⟨6, .zero, .zero, .right, .stay⟩,
  ⟨5, .blank, .one, .stay, .left⟩,
  ⟨2, .zero, .zero, .stay, .stay⟩,
  ⟨6, .one, .one, .right, .stay⟩,
  ⟨2, .blank, .zero, .left, .left⟩,
  ⟨5, .one, .one, .left, .stay⟩,
  ⟨5, .blank, .one, .right, .right⟩,
  ⟨5, .blank, .blank, .right, .left⟩,
  ⟨2, .one, .zero, .right, .left⟩,
  ⟨3, .blank, .zero, .stay, .left⟩,
  ⟨0, .blank, .zero, .stay, .stay⟩,
  ⟨0, .blank, .zero, .left, .stay⟩,
  ⟨1, .zero, .zero, .stay, .stay⟩,
  ⟨6, .one, .one, .left, .left⟩,
  ⟨0, .one, .zero, .right, .right⟩,
  ⟨5, .blank, .blank, .right, .left⟩,
  ⟨0, .blank, .zero, .left, .stay⟩,
  ⟨5, .zero, .blank, .right, .stay⟩,
  ⟨4, .zero, .one, .stay, .stay⟩,
  ⟨5, .zero, .blank, .right, .left⟩,
  ⟨6, .one, .one, .left, .stay⟩,
  ⟨6, .blank, .one, .right, .right⟩,
  ⟨5, .one, .zero, .left, .right⟩,
  ⟨2, .one, .zero, .right, .stay⟩,
  ⟨0, .one, .one, .right, .stay⟩,
  ⟨2, .zero, .blank, .right, .right⟩,
  ⟨0, .blank, .blank, .left, .stay⟩,
  ⟨3, .blank, .zero, .right, .right⟩,
  ⟨2, .zero, .one, .right, .stay⟩,
  ⟨3, .zero, .one, .left, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
