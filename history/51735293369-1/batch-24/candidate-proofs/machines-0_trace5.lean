import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨3, .one, .blank, .left, .right⟩,
  ⟨6, .zero, .one, .stay, .right⟩,
  ⟨6, .zero, .blank, .right, .right⟩,
  ⟨5, .zero, .blank, .right, .left⟩,
  ⟨1, .one, .zero, .left, .right⟩,
  ⟨5, .one, .blank, .right, .right⟩,
  ⟨5, .one, .one, .left, .left⟩,
  ⟨3, .blank, .zero, .right, .stay⟩,
  ⟨2, .blank, .one, .left, .stay⟩,
  ⟨1, .one, .zero, .stay, .stay⟩,
  ⟨5, .zero, .blank, .left, .stay⟩,
  ⟨2, .zero, .zero, .left, .right⟩,
  ⟨3, .one, .one, .left, .left⟩,
  ⟨0, .blank, .blank, .left, .stay⟩,
  ⟨4, .blank, .blank, .stay, .left⟩,
  ⟨0, .blank, .blank, .right, .left⟩,
  ⟨4, .zero, .one, .right, .right⟩,
  ⟨5, .zero, .blank, .left, .right⟩,
  ⟨4, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .one, .stay, .left⟩,
  ⟨6, .blank, .one, .stay, .stay⟩,
  ⟨0, .one, .blank, .left, .left⟩,
  ⟨5, .one, .blank, .stay, .right⟩,
  ⟨5, .one, .one, .stay, .stay⟩,
  ⟨5, .blank, .zero, .left, .left⟩,
  ⟨1, .one, .blank, .stay, .right⟩,
  ⟨4, .one, .blank, .stay, .stay⟩,
  ⟨1, .one, .blank, .left, .right⟩,
  ⟨1, .blank, .zero, .left, .stay⟩,
  ⟨3, .one, .zero, .left, .stay⟩,
  ⟨0, .zero, .one, .right, .right⟩,
  ⟨1, .zero, .one, .right, .left⟩,
  ⟨0, .zero, .one, .stay, .right⟩,
  ⟨3, .blank, .zero, .right, .right⟩,
  ⟨1, .blank, .blank, .left, .right⟩,
  ⟨2, .zero, .zero, .stay, .left⟩,
  ⟨2, .blank, .blank, .right, .stay⟩,
  ⟨0, .one, .one, .stay, .right⟩,
  ⟨5, .one, .one, .left, .left⟩,
  ⟨2, .one, .one, .left, .left⟩,
  ⟨6, .one, .one, .stay, .left⟩,
  ⟨4, .blank, .zero, .left, .right⟩,
  ⟨4, .blank, .blank, .stay, .left⟩,
  ⟨0, .blank, .blank, .right, .stay⟩,
  ⟨5, .one, .one, .stay, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
