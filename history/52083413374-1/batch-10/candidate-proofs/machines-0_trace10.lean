import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨1, .zero, .one, .stay, .right⟩,
  ⟨0, .one, .zero, .left, .left⟩,
  ⟨6, .one, .zero, .stay, .left⟩,
  ⟨4, .one, .one, .right, .right⟩,
  ⟨5, .blank, .zero, .left, .right⟩,
  ⟨4, .one, .blank, .stay, .right⟩,
  ⟨0, .zero, .blank, .left, .right⟩,
  ⟨5, .blank, .one, .stay, .stay⟩,
  ⟨2, .one, .zero, .stay, .right⟩,
  ⟨3, .zero, .one, .right, .stay⟩,
  ⟨0, .zero, .blank, .left, .left⟩,
  ⟨6, .blank, .one, .stay, .left⟩,
  ⟨6, .zero, .one, .right, .left⟩,
  ⟨1, .blank, .zero, .right, .stay⟩,
  ⟨0, .blank, .blank, .right, .right⟩,
  ⟨3, .one, .blank, .left, .stay⟩,
  ⟨2, .blank, .one, .left, .left⟩,
  ⟨4, .zero, .one, .left, .stay⟩,
  ⟨5, .zero, .one, .right, .stay⟩,
  ⟨4, .one, .zero, .stay, .right⟩,
  ⟨1, .zero, .one, .stay, .left⟩,
  ⟨0, .blank, .one, .stay, .left⟩,
  ⟨5, .zero, .zero, .left, .stay⟩,
  ⟨3, .one, .blank, .right, .stay⟩,
  ⟨5, .blank, .blank, .left, .right⟩,
  ⟨2, .zero, .one, .left, .left⟩,
  ⟨1, .blank, .zero, .right, .right⟩,
  ⟨1, .one, .one, .left, .left⟩,
  ⟨0, .zero, .zero, .right, .stay⟩,
  ⟨6, .zero, .one, .stay, .left⟩,
  ⟨6, .one, .one, .left, .left⟩,
  ⟨2, .one, .one, .stay, .left⟩,
  ⟨1, .one, .blank, .right, .left⟩,
  ⟨1, .zero, .blank, .stay, .left⟩,
  ⟨1, .zero, .one, .stay, .stay⟩,
  ⟨2, .blank, .zero, .stay, .right⟩,
  ⟨4, .zero, .zero, .right, .left⟩,
  ⟨1, .blank, .zero, .right, .left⟩,
  ⟨5, .zero, .blank, .left, .right⟩,
  ⟨6, .one, .blank, .left, .stay⟩,
  ⟨3, .zero, .zero, .left, .right⟩,
  ⟨6, .one, .blank, .right, .right⟩,
  ⟨4, .blank, .blank, .stay, .right⟩,
  ⟨3, .blank, .blank, .stay, .left⟩,
  ⟨0, .zero, .zero, .stay, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
