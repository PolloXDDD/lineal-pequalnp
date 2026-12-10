import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨1, .blank, .blank, .left, .right⟩,
  ⟨3, .zero, .blank, .right, .stay⟩,
  ⟨4, .one, .one, .left, .stay⟩,
  ⟨3, .zero, .one, .left, .right⟩,
  ⟨3, .blank, .one, .right, .left⟩,
  ⟨6, .zero, .zero, .stay, .stay⟩,
  ⟨4, .one, .blank, .left, .right⟩,
  ⟨3, .zero, .blank, .right, .right⟩,
  ⟨4, .zero, .blank, .right, .left⟩,
  ⟨5, .one, .one, .stay, .right⟩,
  ⟨0, .zero, .zero, .right, .stay⟩,
  ⟨5, .one, .blank, .right, .right⟩,
  ⟨2, .one, .one, .stay, .right⟩,
  ⟨1, .blank, .one, .stay, .left⟩,
  ⟨3, .zero, .one, .right, .left⟩,
  ⟨6, .one, .blank, .stay, .left⟩,
  ⟨1, .one, .blank, .left, .stay⟩,
  ⟨6, .zero, .one, .right, .stay⟩,
  ⟨1, .one, .blank, .stay, .right⟩,
  ⟨1, .zero, .blank, .left, .right⟩,
  ⟨0, .one, .zero, .left, .stay⟩,
  ⟨4, .one, .blank, .right, .right⟩,
  ⟨0, .zero, .zero, .stay, .stay⟩,
  ⟨6, .one, .one, .left, .stay⟩,
  ⟨5, .zero, .zero, .stay, .right⟩,
  ⟨2, .one, .zero, .left, .left⟩,
  ⟨0, .blank, .blank, .left, .right⟩,
  ⟨0, .zero, .blank, .stay, .stay⟩,
  ⟨5, .zero, .blank, .right, .left⟩,
  ⟨4, .zero, .one, .left, .stay⟩,
  ⟨0, .blank, .blank, .stay, .left⟩,
  ⟨6, .one, .zero, .right, .stay⟩,
  ⟨0, .one, .zero, .right, .right⟩,
  ⟨4, .blank, .blank, .right, .right⟩,
  ⟨2, .zero, .zero, .right, .left⟩,
  ⟨3, .blank, .zero, .right, .stay⟩,
  ⟨6, .one, .one, .stay, .right⟩,
  ⟨2, .one, .blank, .left, .stay⟩,
  ⟨0, .one, .one, .left, .left⟩,
  ⟨1, .zero, .blank, .left, .stay⟩,
  ⟨1, .zero, .blank, .right, .stay⟩,
  ⟨0, .one, .blank, .left, .stay⟩,
  ⟨0, .zero, .blank, .stay, .left⟩,
  ⟨3, .blank, .zero, .stay, .left⟩,
  ⟨0, .zero, .one, .stay, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
