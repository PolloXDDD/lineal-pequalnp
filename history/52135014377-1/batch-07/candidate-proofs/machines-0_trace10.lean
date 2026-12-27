import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨1, .zero, .zero, .left, .right⟩,
  ⟨4, .one, .zero, .stay, .right⟩,
  ⟨5, .zero, .blank, .stay, .right⟩,
  ⟨5, .blank, .blank, .right, .left⟩,
  ⟨2, .blank, .blank, .stay, .right⟩,
  ⟨3, .zero, .blank, .stay, .right⟩,
  ⟨4, .zero, .blank, .right, .right⟩,
  ⟨0, .zero, .one, .stay, .left⟩,
  ⟨0, .one, .blank, .left, .right⟩,
  ⟨5, .blank, .blank, .stay, .left⟩,
  ⟨3, .one, .one, .left, .left⟩,
  ⟨3, .blank, .one, .stay, .right⟩,
  ⟨2, .one, .one, .stay, .right⟩,
  ⟨0, .blank, .blank, .stay, .stay⟩,
  ⟨5, .zero, .blank, .stay, .stay⟩,
  ⟨6, .blank, .one, .right, .right⟩,
  ⟨4, .blank, .blank, .right, .right⟩,
  ⟨4, .blank, .blank, .left, .left⟩,
  ⟨6, .one, .zero, .stay, .right⟩,
  ⟨3, .zero, .one, .left, .right⟩,
  ⟨1, .zero, .blank, .right, .left⟩,
  ⟨2, .zero, .blank, .stay, .left⟩,
  ⟨4, .zero, .blank, .stay, .right⟩,
  ⟨5, .one, .zero, .stay, .stay⟩,
  ⟨2, .one, .zero, .left, .right⟩,
  ⟨4, .blank, .blank, .right, .right⟩,
  ⟨0, .blank, .zero, .right, .stay⟩,
  ⟨2, .blank, .one, .right, .left⟩,
  ⟨3, .one, .blank, .left, .left⟩,
  ⟨0, .zero, .one, .stay, .right⟩,
  ⟨1, .zero, .zero, .right, .left⟩,
  ⟨3, .one, .zero, .right, .right⟩,
  ⟨2, .blank, .zero, .left, .stay⟩,
  ⟨6, .one, .one, .right, .right⟩,
  ⟨3, .one, .blank, .stay, .left⟩,
  ⟨5, .blank, .one, .right, .right⟩,
  ⟨3, .zero, .one, .stay, .stay⟩,
  ⟨4, .zero, .one, .right, .left⟩,
  ⟨3, .blank, .blank, .right, .right⟩,
  ⟨3, .zero, .zero, .right, .left⟩,
  ⟨0, .one, .one, .right, .left⟩,
  ⟨1, .one, .one, .stay, .right⟩,
  ⟨2, .blank, .blank, .left, .stay⟩,
  ⟨5, .one, .zero, .right, .stay⟩,
  ⟨2, .zero, .blank, .left, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
