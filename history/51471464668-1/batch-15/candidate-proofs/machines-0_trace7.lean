import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨4, .one, .zero, .left, .left⟩,
  ⟨6, .one, .one, .stay, .stay⟩,
  ⟨1, .one, .one, .stay, .right⟩,
  ⟨6, .one, .blank, .stay, .left⟩,
  ⟨0, .zero, .one, .stay, .right⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨2, .zero, .zero, .stay, .left⟩,
  ⟨5, .zero, .one, .left, .right⟩,
  ⟨6, .one, .blank, .left, .stay⟩,
  ⟨5, .one, .zero, .left, .stay⟩,
  ⟨1, .one, .blank, .left, .stay⟩,
  ⟨0, .one, .blank, .right, .stay⟩,
  ⟨5, .blank, .one, .left, .right⟩,
  ⟨5, .one, .blank, .right, .right⟩,
  ⟨5, .blank, .blank, .right, .left⟩,
  ⟨4, .zero, .blank, .stay, .right⟩,
  ⟨2, .zero, .one, .left, .right⟩,
  ⟨5, .blank, .zero, .stay, .stay⟩,
  ⟨3, .blank, .blank, .left, .right⟩,
  ⟨1, .one, .zero, .left, .stay⟩,
  ⟨1, .zero, .one, .stay, .stay⟩,
  ⟨0, .one, .one, .stay, .stay⟩,
  ⟨6, .one, .one, .left, .right⟩,
  ⟨6, .one, .one, .left, .left⟩,
  ⟨4, .one, .zero, .left, .right⟩,
  ⟨6, .blank, .zero, .right, .left⟩,
  ⟨4, .one, .blank, .right, .right⟩,
  ⟨3, .zero, .zero, .right, .right⟩,
  ⟨5, .zero, .one, .right, .right⟩,
  ⟨0, .one, .blank, .right, .stay⟩,
  ⟨1, .one, .one, .right, .stay⟩,
  ⟨2, .zero, .zero, .right, .right⟩,
  ⟨4, .zero, .zero, .stay, .right⟩,
  ⟨6, .blank, .one, .right, .stay⟩,
  ⟨5, .blank, .zero, .stay, .right⟩,
  ⟨3, .one, .blank, .stay, .left⟩,
  ⟨5, .zero, .zero, .right, .left⟩,
  ⟨5, .zero, .blank, .right, .left⟩,
  ⟨0, .zero, .zero, .stay, .left⟩,
  ⟨3, .one, .blank, .stay, .stay⟩,
  ⟨0, .blank, .zero, .right, .left⟩,
  ⟨3, .blank, .blank, .left, .stay⟩,
  ⟨0, .blank, .zero, .left, .stay⟩,
  ⟨2, .zero, .blank, .right, .left⟩,
  ⟨3, .blank, .blank, .stay, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
