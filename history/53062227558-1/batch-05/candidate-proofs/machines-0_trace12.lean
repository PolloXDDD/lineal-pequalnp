import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨5, .blank, .zero, .stay, .left⟩,
  ⟨4, .one, .zero, .right, .stay⟩,
  ⟨4, .zero, .one, .right, .left⟩,
  ⟨4, .zero, .zero, .left, .left⟩,
  ⟨5, .zero, .one, .right, .stay⟩,
  ⟨6, .zero, .zero, .left, .left⟩,
  ⟨1, .zero, .zero, .stay, .right⟩,
  ⟨3, .one, .zero, .left, .stay⟩,
  ⟨0, .zero, .zero, .left, .stay⟩,
  ⟨6, .zero, .one, .left, .right⟩,
  ⟨0, .one, .blank, .right, .left⟩,
  ⟨5, .zero, .one, .left, .stay⟩,
  ⟨5, .zero, .blank, .right, .left⟩,
  ⟨0, .one, .zero, .stay, .left⟩,
  ⟨3, .blank, .one, .stay, .stay⟩,
  ⟨5, .zero, .zero, .stay, .left⟩,
  ⟨2, .one, .one, .stay, .right⟩,
  ⟨3, .zero, .one, .stay, .stay⟩,
  ⟨6, .blank, .zero, .stay, .right⟩,
  ⟨4, .blank, .one, .left, .right⟩,
  ⟨6, .blank, .zero, .stay, .left⟩,
  ⟨0, .zero, .one, .stay, .right⟩,
  ⟨4, .blank, .blank, .right, .right⟩,
  ⟨2, .blank, .blank, .left, .left⟩,
  ⟨3, .blank, .one, .stay, .stay⟩,
  ⟨2, .zero, .zero, .right, .right⟩,
  ⟨6, .zero, .zero, .stay, .left⟩,
  ⟨5, .zero, .one, .right, .right⟩,
  ⟨1, .blank, .one, .left, .left⟩,
  ⟨0, .blank, .blank, .right, .stay⟩,
  ⟨2, .blank, .zero, .stay, .stay⟩,
  ⟨3, .blank, .zero, .right, .right⟩,
  ⟨4, .one, .zero, .right, .right⟩,
  ⟨4, .blank, .zero, .stay, .stay⟩,
  ⟨5, .blank, .blank, .right, .right⟩,
  ⟨3, .one, .one, .left, .right⟩,
  ⟨5, .zero, .one, .right, .right⟩,
  ⟨0, .zero, .blank, .right, .left⟩,
  ⟨1, .blank, .one, .stay, .right⟩,
  ⟨0, .one, .zero, .right, .stay⟩,
  ⟨3, .zero, .blank, .stay, .right⟩,
  ⟨3, .blank, .zero, .left, .right⟩,
  ⟨4, .zero, .zero, .stay, .left⟩,
  ⟨5, .blank, .zero, .right, .right⟩,
  ⟨4, .one, .one, .right, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
