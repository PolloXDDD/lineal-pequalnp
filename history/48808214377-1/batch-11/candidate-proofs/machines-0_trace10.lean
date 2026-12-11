import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨1, .zero, .zero, .left, .right⟩,
  ⟨6, .one, .zero, .stay, .right⟩,
  ⟨5, .zero, .blank, .left, .left⟩,
  ⟨3, .one, .blank, .stay, .stay⟩,
  ⟨0, .blank, .blank, .left, .left⟩,
  ⟨6, .one, .blank, .stay, .left⟩,
  ⟨5, .blank, .blank, .right, .stay⟩,
  ⟨6, .blank, .one, .left, .right⟩,
  ⟨2, .blank, .one, .right, .right⟩,
  ⟨1, .blank, .blank, .left, .left⟩,
  ⟨4, .one, .blank, .right, .right⟩,
  ⟨2, .blank, .one, .left, .stay⟩,
  ⟨6, .zero, .zero, .right, .stay⟩,
  ⟨0, .blank, .blank, .stay, .left⟩,
  ⟨4, .blank, .zero, .left, .right⟩,
  ⟨2, .blank, .blank, .left, .left⟩,
  ⟨5, .blank, .zero, .right, .right⟩,
  ⟨4, .one, .zero, .left, .stay⟩,
  ⟨0, .zero, .blank, .stay, .left⟩,
  ⟨5, .zero, .one, .left, .left⟩,
  ⟨5, .blank, .one, .right, .right⟩,
  ⟨1, .blank, .one, .left, .left⟩,
  ⟨6, .blank, .blank, .stay, .stay⟩,
  ⟨6, .one, .blank, .left, .left⟩,
  ⟨4, .one, .zero, .right, .left⟩,
  ⟨5, .one, .one, .right, .stay⟩,
  ⟨5, .one, .zero, .left, .right⟩,
  ⟨4, .one, .one, .right, .stay⟩,
  ⟨3, .one, .blank, .stay, .right⟩,
  ⟨2, .one, .one, .left, .stay⟩,
  ⟨6, .one, .one, .left, .left⟩,
  ⟨4, .one, .one, .left, .left⟩,
  ⟨0, .one, .zero, .right, .right⟩,
  ⟨5, .zero, .blank, .stay, .stay⟩,
  ⟨6, .blank, .one, .right, .left⟩,
  ⟨4, .one, .zero, .right, .left⟩,
  ⟨0, .one, .one, .stay, .right⟩,
  ⟨1, .zero, .one, .stay, .left⟩,
  ⟨3, .one, .blank, .right, .right⟩,
  ⟨3, .one, .one, .right, .stay⟩,
  ⟨4, .blank, .zero, .left, .stay⟩,
  ⟨5, .one, .zero, .stay, .stay⟩,
  ⟨1, .zero, .one, .right, .stay⟩,
  ⟨5, .one, .one, .left, .stay⟩,
  ⟨4, .blank, .one, .right, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
