import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨6, .one, .one, .left, .stay⟩,
  ⟨1, .one, .blank, .left, .stay⟩,
  ⟨2, .one, .zero, .left, .right⟩,
  ⟨1, .one, .one, .stay, .right⟩,
  ⟨4, .one, .blank, .right, .right⟩,
  ⟨3, .zero, .blank, .left, .right⟩,
  ⟨3, .one, .zero, .left, .right⟩,
  ⟨0, .blank, .zero, .stay, .stay⟩,
  ⟨5, .blank, .zero, .right, .stay⟩,
  ⟨6, .blank, .one, .right, .right⟩,
  ⟨4, .blank, .zero, .stay, .stay⟩,
  ⟨0, .zero, .blank, .stay, .right⟩,
  ⟨1, .zero, .one, .right, .stay⟩,
  ⟨5, .blank, .one, .right, .stay⟩,
  ⟨4, .blank, .one, .left, .right⟩,
  ⟨0, .zero, .zero, .left, .stay⟩,
  ⟨3, .one, .blank, .left, .left⟩,
  ⟨5, .zero, .zero, .right, .left⟩,
  ⟨0, .blank, .zero, .stay, .right⟩,
  ⟨3, .blank, .blank, .stay, .stay⟩,
  ⟨6, .one, .zero, .left, .stay⟩,
  ⟨6, .one, .zero, .right, .right⟩,
  ⟨2, .blank, .blank, .left, .stay⟩,
  ⟨1, .zero, .blank, .stay, .left⟩,
  ⟨1, .blank, .blank, .stay, .stay⟩,
  ⟨4, .blank, .one, .right, .left⟩,
  ⟨6, .one, .zero, .stay, .right⟩,
  ⟨0, .one, .one, .right, .stay⟩,
  ⟨6, .zero, .one, .stay, .stay⟩,
  ⟨2, .blank, .blank, .stay, .right⟩,
  ⟨3, .blank, .blank, .right, .stay⟩,
  ⟨0, .blank, .zero, .stay, .right⟩,
  ⟨4, .blank, .blank, .left, .right⟩,
  ⟨3, .one, .blank, .stay, .right⟩,
  ⟨3, .blank, .zero, .right, .stay⟩,
  ⟨5, .blank, .one, .right, .left⟩,
  ⟨4, .blank, .zero, .left, .right⟩,
  ⟨6, .blank, .blank, .left, .stay⟩,
  ⟨5, .blank, .blank, .right, .right⟩,
  ⟨6, .zero, .zero, .right, .left⟩,
  ⟨4, .zero, .blank, .right, .left⟩,
  ⟨2, .zero, .blank, .stay, .right⟩,
  ⟨6, .one, .blank, .left, .stay⟩,
  ⟨2, .blank, .zero, .right, .left⟩,
  ⟨5, .one, .one, .stay, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
