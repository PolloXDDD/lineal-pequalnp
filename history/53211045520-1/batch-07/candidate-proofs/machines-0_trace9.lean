import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨0, .zero, .one, .right, .left⟩,
  ⟨0, .one, .one, .right, .left⟩,
  ⟨6, .one, .one, .stay, .right⟩,
  ⟨0, .one, .zero, .right, .stay⟩,
  ⟨3, .zero, .blank, .stay, .stay⟩,
  ⟨5, .one, .blank, .right, .right⟩,
  ⟨2, .one, .blank, .stay, .stay⟩,
  ⟨6, .zero, .blank, .left, .right⟩,
  ⟨3, .zero, .zero, .right, .stay⟩,
  ⟨0, .zero, .blank, .stay, .stay⟩,
  ⟨1, .zero, .blank, .right, .stay⟩,
  ⟨5, .blank, .blank, .right, .right⟩,
  ⟨6, .zero, .one, .left, .left⟩,
  ⟨6, .one, .one, .left, .left⟩,
  ⟨0, .one, .zero, .stay, .left⟩,
  ⟨0, .one, .zero, .stay, .stay⟩,
  ⟨4, .zero, .one, .right, .right⟩,
  ⟨1, .zero, .zero, .stay, .left⟩,
  ⟨0, .one, .blank, .stay, .stay⟩,
  ⟨6, .blank, .zero, .right, .right⟩,
  ⟨0, .zero, .one, .left, .right⟩,
  ⟨5, .blank, .one, .stay, .stay⟩,
  ⟨3, .zero, .zero, .right, .stay⟩,
  ⟨1, .zero, .zero, .stay, .left⟩,
  ⟨5, .zero, .one, .left, .right⟩,
  ⟨1, .zero, .zero, .right, .left⟩,
  ⟨0, .zero, .blank, .right, .right⟩,
  ⟨1, .one, .zero, .stay, .right⟩,
  ⟨3, .zero, .blank, .right, .stay⟩,
  ⟨0, .zero, .one, .right, .right⟩,
  ⟨1, .blank, .zero, .stay, .right⟩,
  ⟨6, .zero, .zero, .stay, .left⟩,
  ⟨3, .one, .zero, .stay, .left⟩,
  ⟨0, .zero, .blank, .left, .right⟩,
  ⟨6, .one, .zero, .stay, .right⟩,
  ⟨4, .zero, .zero, .stay, .stay⟩,
  ⟨4, .one, .one, .right, .left⟩,
  ⟨4, .blank, .zero, .right, .stay⟩,
  ⟨1, .zero, .blank, .right, .right⟩,
  ⟨2, .blank, .one, .left, .stay⟩,
  ⟨5, .blank, .one, .stay, .stay⟩,
  ⟨6, .one, .zero, .left, .stay⟩,
  ⟨6, .blank, .one, .right, .left⟩,
  ⟨3, .blank, .zero, .left, .stay⟩,
  ⟨4, .blank, .blank, .left, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
