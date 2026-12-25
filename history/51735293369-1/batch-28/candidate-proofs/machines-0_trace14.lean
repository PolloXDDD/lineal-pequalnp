import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨5, .blank, .zero, .left, .stay⟩,
  ⟨0, .zero, .blank, .stay, .left⟩,
  ⟨0, .blank, .zero, .left, .stay⟩,
  ⟨0, .one, .one, .right, .right⟩,
  ⟨1, .zero, .blank, .left, .right⟩,
  ⟨4, .zero, .blank, .left, .right⟩,
  ⟨3, .one, .blank, .left, .stay⟩,
  ⟨6, .blank, .one, .right, .right⟩,
  ⟨6, .one, .zero, .stay, .left⟩,
  ⟨2, .one, .zero, .stay, .right⟩,
  ⟨4, .zero, .zero, .stay, .right⟩,
  ⟨2, .blank, .zero, .stay, .right⟩,
  ⟨3, .one, .blank, .left, .right⟩,
  ⟨0, .one, .zero, .right, .left⟩,
  ⟨5, .zero, .zero, .stay, .left⟩,
  ⟨0, .blank, .blank, .stay, .right⟩,
  ⟨4, .blank, .one, .stay, .right⟩,
  ⟨3, .one, .zero, .left, .stay⟩,
  ⟨6, .one, .one, .left, .stay⟩,
  ⟨1, .blank, .blank, .left, .right⟩,
  ⟨5, .zero, .one, .left, .stay⟩,
  ⟨5, .one, .blank, .left, .stay⟩,
  ⟨2, .one, .one, .right, .stay⟩,
  ⟨4, .one, .zero, .left, .stay⟩,
  ⟨6, .zero, .blank, .stay, .left⟩,
  ⟨2, .zero, .blank, .right, .stay⟩,
  ⟨0, .zero, .blank, .right, .stay⟩,
  ⟨0, .blank, .one, .stay, .right⟩,
  ⟨2, .zero, .one, .stay, .left⟩,
  ⟨5, .zero, .zero, .right, .left⟩,
  ⟨5, .blank, .one, .left, .stay⟩,
  ⟨2, .blank, .zero, .left, .right⟩,
  ⟨6, .zero, .one, .left, .right⟩,
  ⟨0, .blank, .one, .stay, .right⟩,
  ⟨1, .blank, .one, .stay, .stay⟩,
  ⟨4, .one, .one, .left, .stay⟩,
  ⟨0, .zero, .zero, .right, .right⟩,
  ⟨1, .one, .one, .left, .right⟩,
  ⟨3, .zero, .one, .stay, .stay⟩,
  ⟨1, .zero, .blank, .left, .left⟩,
  ⟨1, .one, .zero, .right, .left⟩,
  ⟨1, .one, .blank, .right, .stay⟩,
  ⟨1, .blank, .one, .right, .stay⟩,
  ⟨1, .one, .zero, .left, .stay⟩,
  ⟨4, .blank, .one, .left, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
