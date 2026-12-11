import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨5, .one, .one, .left, .right⟩,
  ⟨2, .blank, .zero, .stay, .stay⟩,
  ⟨3, .one, .one, .stay, .stay⟩,
  ⟨5, .blank, .one, .left, .right⟩,
  ⟨4, .one, .one, .stay, .left⟩,
  ⟨3, .blank, .blank, .left, .stay⟩,
  ⟨1, .one, .zero, .right, .right⟩,
  ⟨4, .one, .zero, .stay, .left⟩,
  ⟨1, .zero, .blank, .left, .stay⟩,
  ⟨3, .one, .blank, .stay, .stay⟩,
  ⟨4, .zero, .blank, .left, .right⟩,
  ⟨5, .zero, .one, .left, .stay⟩,
  ⟨2, .one, .one, .right, .stay⟩,
  ⟨0, .zero, .zero, .right, .left⟩,
  ⟨4, .blank, .one, .left, .right⟩,
  ⟨4, .one, .blank, .left, .right⟩,
  ⟨0, .zero, .one, .right, .left⟩,
  ⟨0, .blank, .zero, .right, .right⟩,
  ⟨2, .one, .zero, .right, .stay⟩,
  ⟨4, .zero, .one, .left, .right⟩,
  ⟨5, .zero, .zero, .left, .stay⟩,
  ⟨5, .zero, .one, .right, .right⟩,
  ⟨3, .zero, .blank, .right, .stay⟩,
  ⟨3, .blank, .zero, .stay, .right⟩,
  ⟨5, .one, .blank, .stay, .left⟩,
  ⟨3, .one, .blank, .right, .left⟩,
  ⟨6, .one, .blank, .right, .stay⟩,
  ⟨2, .one, .blank, .right, .left⟩,
  ⟨2, .one, .zero, .stay, .right⟩,
  ⟨3, .one, .blank, .right, .stay⟩,
  ⟨5, .zero, .one, .stay, .right⟩,
  ⟨6, .one, .zero, .left, .left⟩,
  ⟨1, .one, .zero, .left, .right⟩,
  ⟨0, .one, .one, .right, .stay⟩,
  ⟨3, .one, .one, .right, .right⟩,
  ⟨6, .blank, .zero, .left, .stay⟩,
  ⟨3, .blank, .blank, .left, .stay⟩,
  ⟨4, .one, .one, .stay, .left⟩,
  ⟨3, .one, .blank, .right, .stay⟩,
  ⟨5, .blank, .blank, .right, .stay⟩,
  ⟨3, .blank, .zero, .stay, .right⟩,
  ⟨5, .one, .blank, .right, .left⟩,
  ⟨3, .blank, .blank, .left, .stay⟩,
  ⟨6, .blank, .zero, .right, .stay⟩,
  ⟨4, .one, .zero, .right, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
