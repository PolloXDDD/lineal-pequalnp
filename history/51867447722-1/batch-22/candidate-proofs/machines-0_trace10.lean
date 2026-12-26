import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨3, .zero, .blank, .right, .left⟩,
  ⟨6, .one, .zero, .stay, .left⟩,
  ⟨5, .zero, .blank, .right, .stay⟩,
  ⟨0, .one, .one, .right, .left⟩,
  ⟨5, .zero, .blank, .right, .left⟩,
  ⟨3, .zero, .blank, .left, .stay⟩,
  ⟨4, .one, .blank, .left, .stay⟩,
  ⟨4, .blank, .zero, .stay, .right⟩,
  ⟨2, .zero, .one, .left, .left⟩,
  ⟨6, .blank, .blank, .left, .left⟩,
  ⟨2, .one, .zero, .stay, .right⟩,
  ⟨5, .zero, .zero, .stay, .right⟩,
  ⟨5, .blank, .blank, .stay, .right⟩,
  ⟨6, .one, .blank, .right, .left⟩,
  ⟨0, .blank, .blank, .left, .stay⟩,
  ⟨1, .one, .blank, .left, .left⟩,
  ⟨2, .zero, .one, .left, .stay⟩,
  ⟨2, .zero, .zero, .stay, .left⟩,
  ⟨5, .one, .one, .stay, .stay⟩,
  ⟨3, .zero, .zero, .stay, .stay⟩,
  ⟨1, .one, .blank, .left, .stay⟩,
  ⟨3, .zero, .zero, .right, .right⟩,
  ⟨2, .blank, .zero, .left, .left⟩,
  ⟨1, .zero, .one, .left, .right⟩,
  ⟨5, .blank, .one, .right, .left⟩,
  ⟨3, .zero, .blank, .stay, .right⟩,
  ⟨4, .blank, .blank, .stay, .stay⟩,
  ⟨2, .blank, .blank, .left, .left⟩,
  ⟨4, .one, .one, .stay, .right⟩,
  ⟨5, .one, .blank, .stay, .left⟩,
  ⟨0, .blank, .zero, .stay, .stay⟩,
  ⟨5, .one, .blank, .right, .left⟩,
  ⟨3, .one, .one, .left, .stay⟩,
  ⟨6, .one, .blank, .left, .right⟩,
  ⟨2, .zero, .zero, .right, .stay⟩,
  ⟨5, .blank, .one, .right, .stay⟩,
  ⟨2, .blank, .one, .stay, .right⟩,
  ⟨0, .zero, .blank, .stay, .right⟩,
  ⟨3, .blank, .zero, .stay, .left⟩,
  ⟨5, .zero, .one, .left, .right⟩,
  ⟨0, .zero, .zero, .left, .right⟩,
  ⟨6, .blank, .one, .left, .stay⟩,
  ⟨3, .one, .one, .right, .left⟩,
  ⟨0, .blank, .blank, .left, .right⟩,
  ⟨2, .blank, .blank, .left, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
