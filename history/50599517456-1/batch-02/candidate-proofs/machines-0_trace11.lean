import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨2, .one, .blank, .right, .stay⟩,
  ⟨0, .one, .blank, .stay, .right⟩,
  ⟨0, .zero, .one, .right, .left⟩,
  ⟨6, .one, .blank, .left, .left⟩,
  ⟨4, .blank, .one, .left, .stay⟩,
  ⟨0, .one, .zero, .right, .right⟩,
  ⟨0, .blank, .one, .right, .right⟩,
  ⟨6, .one, .zero, .left, .right⟩,
  ⟨2, .blank, .blank, .stay, .stay⟩,
  ⟨0, .blank, .zero, .left, .left⟩,
  ⟨0, .one, .blank, .left, .stay⟩,
  ⟨5, .zero, .blank, .left, .right⟩,
  ⟨3, .blank, .zero, .right, .stay⟩,
  ⟨3, .zero, .zero, .stay, .right⟩,
  ⟨4, .blank, .one, .left, .right⟩,
  ⟨4, .one, .zero, .right, .right⟩,
  ⟨1, .zero, .zero, .right, .left⟩,
  ⟨6, .one, .zero, .stay, .left⟩,
  ⟨1, .zero, .one, .stay, .stay⟩,
  ⟨5, .one, .blank, .left, .left⟩,
  ⟨0, .blank, .one, .stay, .stay⟩,
  ⟨0, .blank, .one, .left, .stay⟩,
  ⟨6, .blank, .zero, .stay, .left⟩,
  ⟨5, .zero, .zero, .right, .stay⟩,
  ⟨3, .zero, .blank, .stay, .right⟩,
  ⟨4, .one, .zero, .right, .stay⟩,
  ⟨6, .zero, .zero, .left, .stay⟩,
  ⟨4, .one, .zero, .right, .stay⟩,
  ⟨4, .zero, .one, .stay, .right⟩,
  ⟨1, .zero, .blank, .stay, .right⟩,
  ⟨3, .one, .zero, .stay, .right⟩,
  ⟨2, .blank, .one, .right, .right⟩,
  ⟨1, .one, .blank, .right, .stay⟩,
  ⟨0, .blank, .zero, .right, .right⟩,
  ⟨1, .blank, .blank, .stay, .stay⟩,
  ⟨6, .zero, .zero, .left, .stay⟩,
  ⟨1, .blank, .one, .left, .right⟩,
  ⟨3, .blank, .zero, .right, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨2, .blank, .zero, .right, .left⟩,
  ⟨3, .blank, .blank, .left, .stay⟩,
  ⟨5, .blank, .one, .right, .stay⟩,
  ⟨6, .one, .zero, .left, .stay⟩,
  ⟨6, .one, .zero, .right, .stay⟩,
  ⟨5, .one, .one, .right, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
