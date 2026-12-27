import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨5, .blank, .zero, .stay, .right⟩,
  ⟨3, .blank, .blank, .stay, .stay⟩,
  ⟨6, .one, .one, .stay, .stay⟩,
  ⟨3, .one, .zero, .left, .stay⟩,
  ⟨3, .one, .one, .left, .right⟩,
  ⟨4, .one, .zero, .stay, .stay⟩,
  ⟨4, .one, .blank, .right, .left⟩,
  ⟨6, .zero, .zero, .stay, .stay⟩,
  ⟨0, .one, .blank, .stay, .right⟩,
  ⟨0, .zero, .one, .right, .stay⟩,
  ⟨6, .one, .one, .left, .left⟩,
  ⟨3, .one, .zero, .right, .right⟩,
  ⟨4, .one, .blank, .stay, .stay⟩,
  ⟨4, .one, .blank, .stay, .stay⟩,
  ⟨3, .one, .blank, .left, .left⟩,
  ⟨0, .blank, .one, .right, .right⟩,
  ⟨3, .one, .zero, .stay, .left⟩,
  ⟨0, .zero, .zero, .stay, .right⟩,
  ⟨1, .one, .one, .stay, .right⟩,
  ⟨6, .blank, .one, .stay, .left⟩,
  ⟨6, .one, .blank, .stay, .left⟩,
  ⟨3, .blank, .one, .stay, .stay⟩,
  ⟨2, .one, .zero, .stay, .left⟩,
  ⟨5, .blank, .one, .stay, .left⟩,
  ⟨0, .zero, .blank, .left, .stay⟩,
  ⟨2, .one, .one, .left, .stay⟩,
  ⟨0, .one, .one, .stay, .left⟩,
  ⟨4, .blank, .blank, .stay, .left⟩,
  ⟨4, .zero, .one, .left, .left⟩,
  ⟨3, .one, .one, .stay, .right⟩,
  ⟨6, .one, .zero, .left, .stay⟩,
  ⟨0, .blank, .blank, .right, .stay⟩,
  ⟨1, .one, .blank, .stay, .stay⟩,
  ⟨1, .zero, .one, .stay, .right⟩,
  ⟨3, .blank, .zero, .left, .stay⟩,
  ⟨6, .blank, .blank, .stay, .right⟩,
  ⟨2, .one, .one, .stay, .left⟩,
  ⟨4, .blank, .one, .right, .stay⟩,
  ⟨4, .one, .one, .stay, .right⟩,
  ⟨3, .zero, .one, .left, .left⟩,
  ⟨4, .blank, .zero, .stay, .stay⟩,
  ⟨3, .one, .blank, .left, .right⟩,
  ⟨1, .zero, .one, .right, .left⟩,
  ⟨0, .zero, .blank, .stay, .right⟩,
  ⟨1, .blank, .one, .right, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
