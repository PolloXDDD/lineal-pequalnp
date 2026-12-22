import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨1, .blank, .one, .stay, .left⟩,
  ⟨3, .blank, .one, .left, .right⟩,
  ⟨0, .one, .one, .stay, .left⟩,
  ⟨1, .one, .blank, .right, .left⟩,
  ⟨1, .blank, .one, .stay, .left⟩,
  ⟨2, .blank, .zero, .stay, .stay⟩,
  ⟨0, .zero, .one, .right, .left⟩,
  ⟨3, .one, .zero, .stay, .right⟩,
  ⟨5, .one, .blank, .right, .right⟩,
  ⟨1, .one, .blank, .right, .stay⟩,
  ⟨4, .zero, .zero, .stay, .stay⟩,
  ⟨0, .blank, .zero, .right, .right⟩,
  ⟨2, .zero, .one, .stay, .left⟩,
  ⟨3, .zero, .blank, .left, .left⟩,
  ⟨1, .blank, .one, .stay, .stay⟩,
  ⟨4, .one, .one, .stay, .left⟩,
  ⟨1, .blank, .blank, .stay, .left⟩,
  ⟨3, .zero, .one, .left, .right⟩,
  ⟨2, .one, .zero, .stay, .right⟩,
  ⟨0, .zero, .one, .left, .right⟩,
  ⟨5, .one, .blank, .right, .left⟩,
  ⟨0, .one, .one, .stay, .stay⟩,
  ⟨6, .zero, .blank, .stay, .left⟩,
  ⟨2, .one, .zero, .stay, .right⟩,
  ⟨0, .zero, .one, .stay, .stay⟩,
  ⟨1, .one, .zero, .left, .right⟩,
  ⟨6, .zero, .blank, .stay, .stay⟩,
  ⟨4, .blank, .blank, .stay, .stay⟩,
  ⟨5, .zero, .zero, .right, .right⟩,
  ⟨6, .zero, .blank, .left, .left⟩,
  ⟨0, .blank, .one, .left, .stay⟩,
  ⟨3, .one, .blank, .left, .left⟩,
  ⟨1, .zero, .one, .stay, .stay⟩,
  ⟨5, .blank, .zero, .right, .right⟩,
  ⟨4, .zero, .one, .stay, .left⟩,
  ⟨6, .blank, .one, .stay, .stay⟩,
  ⟨0, .zero, .one, .right, .right⟩,
  ⟨5, .one, .blank, .right, .left⟩,
  ⟨3, .zero, .one, .left, .stay⟩,
  ⟨5, .zero, .zero, .right, .left⟩,
  ⟨6, .one, .zero, .left, .stay⟩,
  ⟨2, .one, .one, .stay, .right⟩,
  ⟨2, .blank, .zero, .right, .stay⟩,
  ⟨0, .blank, .blank, .right, .stay⟩,
  ⟨5, .blank, .zero, .right, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
