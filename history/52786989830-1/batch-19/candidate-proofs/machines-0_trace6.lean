import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨0, .zero, .zero, .right, .left⟩,
  ⟨2, .one, .one, .right, .stay⟩,
  ⟨0, .blank, .one, .stay, .right⟩,
  ⟨5, .blank, .zero, .right, .stay⟩,
  ⟨4, .zero, .blank, .right, .stay⟩,
  ⟨4, .zero, .one, .stay, .right⟩,
  ⟨6, .blank, .blank, .stay, .stay⟩,
  ⟨6, .zero, .one, .left, .stay⟩,
  ⟨3, .one, .zero, .right, .stay⟩,
  ⟨1, .zero, .zero, .left, .right⟩,
  ⟨3, .zero, .blank, .right, .stay⟩,
  ⟨0, .blank, .blank, .stay, .stay⟩,
  ⟨1, .blank, .one, .right, .left⟩,
  ⟨5, .blank, .blank, .left, .stay⟩,
  ⟨5, .zero, .one, .right, .right⟩,
  ⟨4, .one, .one, .left, .right⟩,
  ⟨6, .one, .blank, .left, .right⟩,
  ⟨6, .blank, .zero, .right, .stay⟩,
  ⟨2, .one, .zero, .left, .left⟩,
  ⟨6, .zero, .zero, .right, .stay⟩,
  ⟨2, .zero, .one, .stay, .stay⟩,
  ⟨1, .zero, .zero, .left, .left⟩,
  ⟨2, .blank, .blank, .left, .right⟩,
  ⟨2, .blank, .one, .right, .right⟩,
  ⟨2, .blank, .one, .left, .right⟩,
  ⟨6, .one, .zero, .stay, .right⟩,
  ⟨2, .zero, .blank, .stay, .stay⟩,
  ⟨4, .blank, .blank, .right, .stay⟩,
  ⟨6, .zero, .blank, .left, .left⟩,
  ⟨3, .zero, .blank, .left, .stay⟩,
  ⟨3, .one, .zero, .left, .left⟩,
  ⟨3, .blank, .blank, .left, .right⟩,
  ⟨3, .one, .blank, .right, .stay⟩,
  ⟨3, .blank, .blank, .stay, .left⟩,
  ⟨3, .blank, .zero, .stay, .stay⟩,
  ⟨4, .one, .zero, .right, .right⟩,
  ⟨2, .zero, .one, .stay, .left⟩,
  ⟨6, .zero, .blank, .right, .stay⟩,
  ⟨3, .one, .blank, .stay, .right⟩,
  ⟨6, .blank, .one, .right, .left⟩,
  ⟨4, .zero, .zero, .stay, .stay⟩,
  ⟨5, .blank, .zero, .right, .stay⟩,
  ⟨0, .blank, .blank, .right, .left⟩,
  ⟨3, .one, .zero, .left, .left⟩,
  ⟨6, .one, .blank, .right, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
