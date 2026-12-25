import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨3, .blank, .blank, .left, .right⟩,
  ⟨1, .one, .zero, .left, .right⟩,
  ⟨4, .one, .blank, .left, .left⟩,
  ⟨5, .blank, .one, .left, .stay⟩,
  ⟨0, .zero, .one, .right, .stay⟩,
  ⟨0, .one, .blank, .right, .left⟩,
  ⟨0, .one, .one, .left, .right⟩,
  ⟨4, .zero, .one, .stay, .right⟩,
  ⟨0, .one, .blank, .right, .left⟩,
  ⟨6, .zero, .zero, .stay, .stay⟩,
  ⟨2, .blank, .blank, .right, .stay⟩,
  ⟨4, .zero, .zero, .stay, .left⟩,
  ⟨3, .one, .zero, .stay, .right⟩,
  ⟨3, .blank, .blank, .stay, .left⟩,
  ⟨5, .zero, .blank, .stay, .stay⟩,
  ⟨1, .zero, .one, .left, .stay⟩,
  ⟨5, .one, .blank, .left, .left⟩,
  ⟨2, .one, .blank, .left, .left⟩,
  ⟨6, .zero, .zero, .stay, .left⟩,
  ⟨3, .zero, .blank, .left, .right⟩,
  ⟨0, .zero, .one, .left, .left⟩,
  ⟨3, .zero, .blank, .right, .right⟩,
  ⟨2, .zero, .one, .right, .right⟩,
  ⟨4, .zero, .one, .right, .left⟩,
  ⟨5, .zero, .zero, .right, .stay⟩,
  ⟨5, .zero, .one, .left, .left⟩,
  ⟨0, .blank, .one, .left, .right⟩,
  ⟨5, .one, .blank, .right, .left⟩,
  ⟨1, .zero, .one, .left, .left⟩,
  ⟨4, .one, .one, .right, .right⟩,
  ⟨0, .zero, .zero, .stay, .stay⟩,
  ⟨1, .zero, .zero, .stay, .left⟩,
  ⟨0, .one, .zero, .left, .stay⟩,
  ⟨3, .one, .one, .left, .stay⟩,
  ⟨6, .zero, .one, .stay, .right⟩,
  ⟨1, .blank, .one, .left, .stay⟩,
  ⟨3, .blank, .one, .right, .stay⟩,
  ⟨5, .one, .blank, .left, .stay⟩,
  ⟨5, .blank, .blank, .left, .right⟩,
  ⟨6, .zero, .blank, .right, .right⟩,
  ⟨5, .one, .one, .right, .right⟩,
  ⟨1, .blank, .blank, .right, .right⟩,
  ⟨0, .blank, .blank, .right, .right⟩,
  ⟨6, .zero, .one, .stay, .stay⟩,
  ⟨2, .blank, .blank, .right, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
