import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨6, .blank, .one, .right, .right⟩,
  ⟨2, .blank, .zero, .stay, .stay⟩,
  ⟨6, .blank, .blank, .stay, .stay⟩,
  ⟨5, .blank, .one, .right, .stay⟩,
  ⟨5, .one, .zero, .right, .left⟩,
  ⟨4, .one, .zero, .left, .right⟩,
  ⟨2, .one, .blank, .stay, .left⟩,
  ⟨4, .blank, .blank, .right, .right⟩,
  ⟨6, .zero, .zero, .stay, .right⟩,
  ⟨4, .zero, .blank, .right, .right⟩,
  ⟨0, .zero, .one, .right, .left⟩,
  ⟨1, .zero, .one, .right, .right⟩,
  ⟨0, .one, .zero, .stay, .stay⟩,
  ⟨3, .one, .blank, .left, .stay⟩,
  ⟨6, .one, .one, .stay, .right⟩,
  ⟨5, .blank, .zero, .right, .stay⟩,
  ⟨4, .blank, .one, .stay, .stay⟩,
  ⟨0, .one, .one, .right, .stay⟩,
  ⟨3, .zero, .blank, .right, .right⟩,
  ⟨5, .one, .blank, .stay, .right⟩,
  ⟨1, .blank, .blank, .right, .right⟩,
  ⟨4, .one, .zero, .stay, .left⟩,
  ⟨0, .blank, .blank, .right, .stay⟩,
  ⟨3, .zero, .blank, .right, .stay⟩,
  ⟨5, .blank, .blank, .left, .right⟩,
  ⟨4, .one, .zero, .right, .stay⟩,
  ⟨6, .zero, .blank, .right, .right⟩,
  ⟨6, .one, .zero, .stay, .left⟩,
  ⟨6, .zero, .one, .stay, .left⟩,
  ⟨0, .zero, .blank, .right, .right⟩,
  ⟨2, .blank, .one, .right, .stay⟩,
  ⟨6, .zero, .one, .left, .stay⟩,
  ⟨1, .zero, .one, .right, .right⟩,
  ⟨1, .zero, .blank, .stay, .stay⟩,
  ⟨0, .zero, .blank, .right, .stay⟩,
  ⟨3, .zero, .zero, .right, .right⟩,
  ⟨4, .blank, .one, .left, .right⟩,
  ⟨5, .one, .blank, .stay, .right⟩,
  ⟨3, .one, .zero, .left, .right⟩,
  ⟨3, .blank, .one, .left, .right⟩,
  ⟨6, .one, .one, .stay, .right⟩,
  ⟨0, .one, .one, .right, .left⟩,
  ⟨6, .zero, .one, .left, .left⟩,
  ⟨4, .zero, .zero, .right, .left⟩,
  ⟨5, .blank, .one, .right, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
