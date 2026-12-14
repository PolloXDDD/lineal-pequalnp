import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨1, .one, .zero, .stay, .left⟩,
  ⟨1, .blank, .zero, .left, .stay⟩,
  ⟨5, .zero, .blank, .right, .stay⟩,
  ⟨3, .blank, .blank, .right, .left⟩,
  ⟨2, .one, .blank, .right, .right⟩,
  ⟨6, .one, .one, .stay, .stay⟩,
  ⟨1, .blank, .one, .stay, .stay⟩,
  ⟨2, .blank, .blank, .left, .left⟩,
  ⟨4, .zero, .blank, .left, .stay⟩,
  ⟨6, .blank, .blank, .stay, .right⟩,
  ⟨6, .blank, .blank, .stay, .left⟩,
  ⟨6, .one, .zero, .stay, .right⟩,
  ⟨4, .zero, .one, .left, .stay⟩,
  ⟨1, .blank, .zero, .left, .stay⟩,
  ⟨0, .blank, .zero, .left, .right⟩,
  ⟨1, .blank, .blank, .right, .stay⟩,
  ⟨5, .zero, .blank, .stay, .left⟩,
  ⟨3, .one, .blank, .right, .left⟩,
  ⟨0, .blank, .zero, .stay, .stay⟩,
  ⟨2, .blank, .zero, .left, .right⟩,
  ⟨0, .blank, .zero, .left, .left⟩,
  ⟨0, .zero, .blank, .stay, .right⟩,
  ⟨5, .zero, .blank, .right, .right⟩,
  ⟨1, .one, .zero, .stay, .right⟩,
  ⟨4, .one, .zero, .stay, .left⟩,
  ⟨5, .zero, .one, .stay, .left⟩,
  ⟨6, .blank, .one, .left, .right⟩,
  ⟨6, .one, .one, .stay, .stay⟩,
  ⟨6, .one, .one, .left, .stay⟩,
  ⟨0, .one, .one, .right, .right⟩,
  ⟨0, .blank, .zero, .right, .left⟩,
  ⟨6, .one, .one, .left, .left⟩,
  ⟨0, .one, .blank, .stay, .right⟩,
  ⟨5, .one, .one, .stay, .stay⟩,
  ⟨0, .zero, .one, .left, .stay⟩,
  ⟨2, .zero, .blank, .right, .left⟩,
  ⟨4, .one, .one, .stay, .stay⟩,
  ⟨6, .blank, .zero, .left, .right⟩,
  ⟨1, .blank, .one, .stay, .right⟩,
  ⟨3, .blank, .one, .left, .right⟩,
  ⟨0, .blank, .zero, .right, .stay⟩,
  ⟨3, .zero, .zero, .left, .right⟩,
  ⟨3, .zero, .one, .left, .stay⟩,
  ⟨2, .one, .one, .right, .stay⟩,
  ⟨1, .blank, .zero, .stay, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
