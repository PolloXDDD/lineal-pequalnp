import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨6, .one, .zero, .left, .stay⟩,
  ⟨3, .one, .blank, .right, .stay⟩,
  ⟨2, .one, .zero, .right, .left⟩,
  ⟨3, .zero, .one, .stay, .left⟩,
  ⟨0, .one, .blank, .stay, .left⟩,
  ⟨3, .one, .blank, .left, .left⟩,
  ⟨4, .blank, .one, .stay, .right⟩,
  ⟨2, .blank, .zero, .right, .right⟩,
  ⟨1, .blank, .zero, .left, .stay⟩,
  ⟨6, .zero, .one, .stay, .right⟩,
  ⟨4, .zero, .one, .left, .left⟩,
  ⟨6, .blank, .one, .stay, .left⟩,
  ⟨3, .one, .one, .stay, .right⟩,
  ⟨6, .zero, .zero, .right, .stay⟩,
  ⟨6, .one, .zero, .right, .left⟩,
  ⟨4, .blank, .zero, .left, .left⟩,
  ⟨5, .zero, .blank, .right, .left⟩,
  ⟨0, .one, .blank, .right, .stay⟩,
  ⟨5, .one, .one, .left, .stay⟩,
  ⟨5, .one, .one, .right, .left⟩,
  ⟨5, .zero, .blank, .stay, .stay⟩,
  ⟨3, .one, .one, .left, .right⟩,
  ⟨1, .one, .blank, .left, .right⟩,
  ⟨5, .one, .blank, .right, .right⟩,
  ⟨4, .zero, .blank, .left, .stay⟩,
  ⟨4, .blank, .blank, .left, .right⟩,
  ⟨1, .blank, .blank, .right, .left⟩,
  ⟨0, .zero, .one, .stay, .stay⟩,
  ⟨6, .blank, .zero, .right, .right⟩,
  ⟨5, .zero, .blank, .left, .right⟩,
  ⟨3, .zero, .one, .left, .left⟩,
  ⟨3, .zero, .zero, .stay, .stay⟩,
  ⟨0, .blank, .zero, .left, .right⟩,
  ⟨0, .zero, .one, .left, .right⟩,
  ⟨2, .blank, .one, .stay, .left⟩,
  ⟨3, .zero, .blank, .stay, .stay⟩,
  ⟨3, .zero, .blank, .left, .right⟩,
  ⟨5, .zero, .zero, .stay, .left⟩,
  ⟨4, .zero, .blank, .left, .left⟩,
  ⟨3, .zero, .blank, .left, .left⟩,
  ⟨4, .zero, .blank, .right, .stay⟩,
  ⟨2, .blank, .blank, .left, .left⟩,
  ⟨0, .one, .blank, .left, .left⟩,
  ⟨4, .one, .blank, .stay, .right⟩,
  ⟨5, .zero, .zero, .stay, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
