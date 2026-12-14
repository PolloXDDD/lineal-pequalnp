import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨4, .zero, .blank, .left, .left⟩,
  ⟨1, .blank, .one, .right, .left⟩,
  ⟨0, .zero, .zero, .stay, .left⟩,
  ⟨0, .one, .one, .stay, .right⟩,
  ⟨1, .zero, .one, .stay, .stay⟩,
  ⟨5, .one, .one, .stay, .left⟩,
  ⟨4, .one, .blank, .stay, .left⟩,
  ⟨6, .one, .zero, .stay, .right⟩,
  ⟨3, .blank, .zero, .stay, .stay⟩,
  ⟨4, .one, .blank, .left, .right⟩,
  ⟨4, .zero, .zero, .stay, .right⟩,
  ⟨4, .one, .blank, .left, .right⟩,
  ⟨5, .one, .zero, .stay, .stay⟩,
  ⟨3, .blank, .blank, .right, .left⟩,
  ⟨5, .one, .zero, .stay, .right⟩,
  ⟨2, .blank, .one, .stay, .left⟩,
  ⟨4, .zero, .one, .left, .right⟩,
  ⟨0, .zero, .blank, .stay, .stay⟩,
  ⟨1, .blank, .blank, .left, .left⟩,
  ⟨5, .zero, .one, .right, .stay⟩,
  ⟨3, .blank, .zero, .right, .right⟩,
  ⟨3, .zero, .one, .left, .right⟩,
  ⟨6, .blank, .blank, .right, .left⟩,
  ⟨4, .blank, .one, .right, .stay⟩,
  ⟨6, .blank, .zero, .stay, .left⟩,
  ⟨3, .zero, .blank, .stay, .right⟩,
  ⟨6, .one, .zero, .stay, .right⟩,
  ⟨5, .zero, .one, .right, .right⟩,
  ⟨3, .blank, .zero, .stay, .left⟩,
  ⟨3, .zero, .blank, .right, .stay⟩,
  ⟨4, .blank, .zero, .left, .stay⟩,
  ⟨5, .blank, .one, .stay, .right⟩,
  ⟨5, .zero, .one, .right, .right⟩,
  ⟨3, .zero, .zero, .stay, .stay⟩,
  ⟨0, .one, .one, .right, .right⟩,
  ⟨2, .one, .zero, .stay, .stay⟩,
  ⟨5, .zero, .one, .stay, .stay⟩,
  ⟨2, .blank, .one, .right, .left⟩,
  ⟨5, .blank, .one, .left, .right⟩,
  ⟨3, .zero, .blank, .right, .right⟩,
  ⟨2, .one, .blank, .right, .right⟩,
  ⟨4, .zero, .zero, .left, .stay⟩,
  ⟨6, .one, .blank, .stay, .left⟩,
  ⟨1, .one, .blank, .left, .left⟩,
  ⟨2, .one, .one, .right, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
