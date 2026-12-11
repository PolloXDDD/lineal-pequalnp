import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨3, .zero, .zero, .right, .stay⟩,
  ⟨4, .blank, .one, .right, .left⟩,
  ⟨3, .blank, .blank, .right, .right⟩,
  ⟨1, .one, .blank, .right, .stay⟩,
  ⟨1, .one, .blank, .stay, .left⟩,
  ⟨6, .one, .one, .left, .stay⟩,
  ⟨6, .zero, .one, .stay, .right⟩,
  ⟨5, .blank, .blank, .right, .left⟩,
  ⟨2, .blank, .one, .stay, .left⟩,
  ⟨3, .one, .zero, .right, .stay⟩,
  ⟨6, .one, .one, .stay, .left⟩,
  ⟨6, .blank, .one, .left, .right⟩,
  ⟨2, .one, .zero, .right, .stay⟩,
  ⟨2, .one, .zero, .stay, .stay⟩,
  ⟨6, .blank, .one, .stay, .right⟩,
  ⟨4, .blank, .one, .stay, .stay⟩,
  ⟨5, .one, .blank, .right, .left⟩,
  ⟨0, .zero, .blank, .stay, .left⟩,
  ⟨4, .zero, .blank, .left, .stay⟩,
  ⟨0, .blank, .blank, .right, .stay⟩,
  ⟨6, .one, .blank, .right, .right⟩,
  ⟨3, .blank, .one, .left, .stay⟩,
  ⟨1, .one, .zero, .right, .left⟩,
  ⟨1, .blank, .one, .stay, .right⟩,
  ⟨0, .zero, .blank, .left, .left⟩,
  ⟨6, .one, .zero, .left, .left⟩,
  ⟨5, .zero, .zero, .right, .right⟩,
  ⟨4, .blank, .blank, .stay, .stay⟩,
  ⟨1, .one, .one, .stay, .right⟩,
  ⟨2, .one, .one, .right, .right⟩,
  ⟨3, .one, .blank, .right, .right⟩,
  ⟨0, .blank, .zero, .left, .right⟩,
  ⟨0, .blank, .one, .left, .left⟩,
  ⟨1, .one, .blank, .left, .right⟩,
  ⟨0, .one, .blank, .stay, .stay⟩,
  ⟨4, .one, .blank, .left, .left⟩,
  ⟨4, .one, .zero, .stay, .stay⟩,
  ⟨6, .zero, .one, .right, .right⟩,
  ⟨0, .one, .zero, .stay, .stay⟩,
  ⟨1, .blank, .zero, .stay, .right⟩,
  ⟨5, .blank, .blank, .stay, .right⟩,
  ⟨0, .blank, .one, .left, .stay⟩,
  ⟨0, .zero, .blank, .right, .left⟩,
  ⟨0, .zero, .zero, .left, .right⟩,
  ⟨6, .one, .zero, .stay, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
