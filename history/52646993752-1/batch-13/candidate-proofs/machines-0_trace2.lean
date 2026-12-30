import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨5, .one, .blank, .left, .right⟩,
  ⟨0, .zero, .one, .left, .right⟩,
  ⟨5, .zero, .blank, .stay, .stay⟩,
  ⟨2, .one, .zero, .left, .right⟩,
  ⟨6, .one, .zero, .left, .left⟩,
  ⟨2, .zero, .zero, .left, .left⟩,
  ⟨5, .blank, .zero, .left, .left⟩,
  ⟨0, .blank, .zero, .right, .stay⟩,
  ⟨2, .zero, .blank, .left, .right⟩,
  ⟨6, .blank, .zero, .right, .right⟩,
  ⟨2, .one, .blank, .stay, .right⟩,
  ⟨0, .blank, .one, .left, .right⟩,
  ⟨5, .one, .zero, .right, .left⟩,
  ⟨1, .zero, .one, .left, .stay⟩,
  ⟨4, .blank, .zero, .right, .right⟩,
  ⟨0, .one, .one, .right, .left⟩,
  ⟨1, .zero, .one, .right, .stay⟩,
  ⟨3, .one, .zero, .right, .right⟩,
  ⟨3, .one, .blank, .stay, .stay⟩,
  ⟨3, .blank, .blank, .right, .right⟩,
  ⟨4, .zero, .blank, .left, .right⟩,
  ⟨2, .one, .one, .stay, .stay⟩,
  ⟨6, .zero, .one, .left, .right⟩,
  ⟨4, .zero, .zero, .left, .left⟩,
  ⟨4, .one, .zero, .left, .stay⟩,
  ⟨5, .blank, .blank, .right, .right⟩,
  ⟨4, .blank, .one, .left, .left⟩,
  ⟨5, .one, .one, .stay, .right⟩,
  ⟨0, .blank, .zero, .left, .right⟩,
  ⟨5, .blank, .zero, .left, .stay⟩,
  ⟨1, .zero, .one, .right, .stay⟩,
  ⟨1, .one, .zero, .left, .left⟩,
  ⟨5, .blank, .blank, .stay, .left⟩,
  ⟨2, .blank, .zero, .right, .stay⟩,
  ⟨5, .blank, .blank, .left, .right⟩,
  ⟨0, .one, .blank, .stay, .stay⟩,
  ⟨2, .one, .one, .right, .right⟩,
  ⟨5, .blank, .blank, .stay, .right⟩,
  ⟨2, .blank, .one, .stay, .stay⟩,
  ⟨5, .blank, .one, .stay, .stay⟩,
  ⟨0, .blank, .zero, .left, .right⟩,
  ⟨6, .blank, .zero, .left, .right⟩,
  ⟨5, .one, .blank, .right, .right⟩,
  ⟨4, .one, .zero, .right, .left⟩,
  ⟨3, .blank, .blank, .left, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
