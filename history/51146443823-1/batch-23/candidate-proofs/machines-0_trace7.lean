import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨6, .one, .zero, .right, .left⟩,
  ⟨3, .one, .one, .left, .stay⟩,
  ⟨6, .zero, .zero, .stay, .right⟩,
  ⟨2, .zero, .blank, .stay, .stay⟩,
  ⟨4, .blank, .one, .right, .right⟩,
  ⟨2, .one, .zero, .left, .left⟩,
  ⟨2, .one, .blank, .right, .right⟩,
  ⟨4, .one, .one, .stay, .right⟩,
  ⟨3, .blank, .blank, .left, .left⟩,
  ⟨5, .zero, .one, .stay, .stay⟩,
  ⟨3, .zero, .blank, .right, .left⟩,
  ⟨1, .one, .blank, .stay, .right⟩,
  ⟨1, .zero, .zero, .right, .stay⟩,
  ⟨6, .one, .one, .right, .stay⟩,
  ⟨0, .zero, .one, .left, .left⟩,
  ⟨0, .blank, .one, .left, .right⟩,
  ⟨4, .zero, .one, .right, .stay⟩,
  ⟨3, .one, .blank, .right, .stay⟩,
  ⟨4, .zero, .blank, .left, .right⟩,
  ⟨3, .one, .one, .left, .left⟩,
  ⟨0, .one, .one, .right, .right⟩,
  ⟨6, .one, .one, .left, .left⟩,
  ⟨5, .zero, .blank, .right, .left⟩,
  ⟨5, .one, .zero, .right, .left⟩,
  ⟨4, .one, .blank, .stay, .right⟩,
  ⟨1, .zero, .one, .right, .stay⟩,
  ⟨6, .zero, .blank, .stay, .stay⟩,
  ⟨5, .blank, .one, .right, .stay⟩,
  ⟨5, .one, .zero, .right, .right⟩,
  ⟨1, .zero, .one, .stay, .stay⟩,
  ⟨5, .zero, .zero, .right, .left⟩,
  ⟨6, .zero, .one, .stay, .right⟩,
  ⟨4, .zero, .blank, .right, .right⟩,
  ⟨3, .blank, .zero, .stay, .right⟩,
  ⟨1, .one, .zero, .left, .right⟩,
  ⟨2, .blank, .one, .stay, .left⟩,
  ⟨0, .blank, .zero, .left, .stay⟩,
  ⟨2, .zero, .one, .stay, .left⟩,
  ⟨3, .one, .zero, .stay, .stay⟩,
  ⟨6, .blank, .one, .right, .right⟩,
  ⟨3, .one, .zero, .right, .left⟩,
  ⟨1, .one, .blank, .stay, .stay⟩,
  ⟨5, .zero, .blank, .right, .right⟩,
  ⟨5, .blank, .blank, .right, .right⟩,
  ⟨0, .zero, .blank, .right, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
