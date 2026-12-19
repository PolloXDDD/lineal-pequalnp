import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨6, .one, .zero, .left, .stay⟩,
  ⟨6, .one, .blank, .left, .right⟩,
  ⟨1, .blank, .one, .left, .left⟩,
  ⟨3, .one, .one, .stay, .left⟩,
  ⟨2, .blank, .one, .left, .left⟩,
  ⟨0, .blank, .zero, .stay, .stay⟩,
  ⟨6, .blank, .blank, .right, .left⟩,
  ⟨1, .one, .one, .left, .right⟩,
  ⟨4, .one, .zero, .left, .right⟩,
  ⟨3, .one, .blank, .stay, .stay⟩,
  ⟨2, .zero, .one, .stay, .stay⟩,
  ⟨6, .one, .zero, .stay, .left⟩,
  ⟨5, .zero, .one, .left, .stay⟩,
  ⟨5, .one, .one, .right, .stay⟩,
  ⟨1, .blank, .one, .right, .left⟩,
  ⟨4, .blank, .one, .left, .left⟩,
  ⟨3, .one, .blank, .right, .stay⟩,
  ⟨6, .one, .one, .stay, .stay⟩,
  ⟨1, .zero, .one, .stay, .left⟩,
  ⟨6, .blank, .blank, .left, .stay⟩,
  ⟨3, .one, .blank, .right, .left⟩,
  ⟨4, .one, .one, .right, .stay⟩,
  ⟨3, .zero, .zero, .right, .right⟩,
  ⟨5, .one, .blank, .right, .right⟩,
  ⟨1, .one, .one, .right, .stay⟩,
  ⟨6, .blank, .one, .stay, .stay⟩,
  ⟨2, .zero, .one, .right, .stay⟩,
  ⟨0, .one, .one, .left, .left⟩,
  ⟨4, .one, .one, .left, .right⟩,
  ⟨0, .blank, .zero, .stay, .stay⟩,
  ⟨5, .blank, .zero, .stay, .stay⟩,
  ⟨0, .zero, .zero, .stay, .right⟩,
  ⟨0, .blank, .zero, .left, .stay⟩,
  ⟨0, .blank, .blank, .right, .left⟩,
  ⟨1, .zero, .one, .stay, .right⟩,
  ⟨0, .one, .blank, .right, .stay⟩,
  ⟨4, .one, .one, .left, .stay⟩,
  ⟨3, .one, .blank, .right, .left⟩,
  ⟨6, .zero, .one, .stay, .right⟩,
  ⟨4, .one, .one, .left, .right⟩,
  ⟨5, .blank, .blank, .left, .stay⟩,
  ⟨1, .one, .zero, .stay, .left⟩,
  ⟨0, .blank, .zero, .right, .right⟩,
  ⟨2, .one, .one, .stay, .right⟩,
  ⟨0, .zero, .one, .stay, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
