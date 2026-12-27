import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨0, .one, .blank, .right, .right⟩,
  ⟨0, .one, .blank, .right, .right⟩,
  ⟨0, .one, .blank, .stay, .right⟩,
  ⟨5, .zero, .one, .left, .stay⟩,
  ⟨1, .one, .blank, .right, .left⟩,
  ⟨2, .one, .one, .right, .left⟩,
  ⟨5, .one, .blank, .stay, .left⟩,
  ⟨0, .blank, .one, .left, .left⟩,
  ⟨3, .zero, .one, .stay, .right⟩,
  ⟨0, .blank, .blank, .stay, .right⟩,
  ⟨3, .one, .blank, .stay, .right⟩,
  ⟨5, .zero, .blank, .right, .right⟩,
  ⟨2, .one, .blank, .stay, .stay⟩,
  ⟨3, .blank, .zero, .right, .right⟩,
  ⟨1, .blank, .zero, .left, .left⟩,
  ⟨4, .zero, .blank, .stay, .stay⟩,
  ⟨0, .one, .blank, .left, .left⟩,
  ⟨6, .blank, .blank, .left, .left⟩,
  ⟨1, .zero, .zero, .right, .stay⟩,
  ⟨3, .blank, .zero, .right, .right⟩,
  ⟨4, .one, .blank, .stay, .stay⟩,
  ⟨4, .zero, .zero, .stay, .right⟩,
  ⟨6, .zero, .zero, .stay, .right⟩,
  ⟨1, .one, .blank, .left, .left⟩,
  ⟨3, .zero, .one, .left, .stay⟩,
  ⟨3, .blank, .one, .left, .right⟩,
  ⟨6, .zero, .one, .left, .left⟩,
  ⟨1, .zero, .zero, .left, .stay⟩,
  ⟨1, .zero, .blank, .left, .left⟩,
  ⟨6, .blank, .one, .stay, .left⟩,
  ⟨5, .zero, .one, .left, .right⟩,
  ⟨2, .one, .zero, .right, .left⟩,
  ⟨6, .zero, .one, .left, .stay⟩,
  ⟨4, .zero, .one, .stay, .left⟩,
  ⟨4, .zero, .blank, .stay, .right⟩,
  ⟨4, .blank, .blank, .right, .right⟩,
  ⟨3, .one, .zero, .right, .right⟩,
  ⟨1, .one, .blank, .right, .stay⟩,
  ⟨4, .blank, .one, .left, .left⟩,
  ⟨5, .one, .one, .left, .left⟩,
  ⟨3, .zero, .one, .left, .left⟩,
  ⟨4, .blank, .zero, .right, .stay⟩,
  ⟨4, .blank, .one, .left, .left⟩,
  ⟨6, .one, .one, .stay, .left⟩,
  ⟨1, .blank, .blank, .right, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
