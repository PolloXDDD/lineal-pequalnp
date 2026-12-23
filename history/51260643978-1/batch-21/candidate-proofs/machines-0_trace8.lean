import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨6, .zero, .blank, .right, .left⟩,
  ⟨6, .blank, .one, .right, .right⟩,
  ⟨6, .blank, .one, .left, .right⟩,
  ⟨4, .one, .blank, .left, .right⟩,
  ⟨5, .blank, .zero, .stay, .stay⟩,
  ⟨5, .zero, .blank, .left, .stay⟩,
  ⟨5, .blank, .zero, .stay, .left⟩,
  ⟨5, .zero, .one, .stay, .right⟩,
  ⟨4, .zero, .blank, .right, .left⟩,
  ⟨6, .zero, .blank, .stay, .left⟩,
  ⟨5, .one, .blank, .left, .stay⟩,
  ⟨6, .blank, .zero, .left, .right⟩,
  ⟨4, .blank, .zero, .left, .stay⟩,
  ⟨3, .blank, .zero, .left, .right⟩,
  ⟨1, .blank, .blank, .left, .right⟩,
  ⟨0, .blank, .blank, .right, .stay⟩,
  ⟨6, .blank, .one, .left, .right⟩,
  ⟨4, .zero, .one, .right, .left⟩,
  ⟨6, .one, .zero, .stay, .left⟩,
  ⟨1, .blank, .blank, .right, .stay⟩,
  ⟨6, .blank, .one, .stay, .right⟩,
  ⟨6, .zero, .blank, .stay, .stay⟩,
  ⟨6, .one, .blank, .right, .stay⟩,
  ⟨3, .blank, .zero, .right, .stay⟩,
  ⟨6, .blank, .one, .right, .left⟩,
  ⟨2, .blank, .zero, .right, .stay⟩,
  ⟨0, .one, .one, .stay, .stay⟩,
  ⟨4, .one, .one, .left, .left⟩,
  ⟨0, .blank, .blank, .left, .left⟩,
  ⟨4, .one, .one, .stay, .left⟩,
  ⟨1, .one, .blank, .left, .stay⟩,
  ⟨2, .blank, .zero, .right, .right⟩,
  ⟨5, .blank, .blank, .stay, .stay⟩,
  ⟨1, .one, .one, .right, .left⟩,
  ⟨3, .blank, .zero, .stay, .right⟩,
  ⟨3, .blank, .blank, .left, .stay⟩,
  ⟨1, .zero, .blank, .right, .stay⟩,
  ⟨3, .blank, .zero, .stay, .left⟩,
  ⟨5, .blank, .blank, .stay, .right⟩,
  ⟨2, .zero, .blank, .right, .stay⟩,
  ⟨6, .zero, .zero, .right, .right⟩,
  ⟨2, .blank, .one, .right, .stay⟩,
  ⟨6, .one, .one, .left, .stay⟩,
  ⟨4, .blank, .zero, .right, .right⟩,
  ⟨1, .zero, .one, .right, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
