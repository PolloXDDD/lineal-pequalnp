import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨5, .zero, .zero, .stay, .left⟩,
  ⟨1, .one, .one, .left, .right⟩,
  ⟨2, .zero, .zero, .left, .left⟩,
  ⟨3, .one, .blank, .stay, .stay⟩,
  ⟨4, .zero, .zero, .right, .right⟩,
  ⟨0, .blank, .blank, .right, .stay⟩,
  ⟨1, .one, .blank, .stay, .stay⟩,
  ⟨6, .zero, .zero, .right, .right⟩,
  ⟨0, .blank, .one, .left, .right⟩,
  ⟨2, .zero, .one, .right, .right⟩,
  ⟨4, .blank, .blank, .right, .stay⟩,
  ⟨2, .zero, .blank, .stay, .stay⟩,
  ⟨0, .one, .one, .stay, .stay⟩,
  ⟨3, .blank, .zero, .stay, .stay⟩,
  ⟨2, .blank, .zero, .stay, .stay⟩,
  ⟨0, .one, .one, .right, .left⟩,
  ⟨5, .zero, .one, .right, .left⟩,
  ⟨5, .zero, .blank, .right, .stay⟩,
  ⟨1, .one, .one, .stay, .right⟩,
  ⟨5, .blank, .zero, .right, .stay⟩,
  ⟨2, .one, .zero, .left, .stay⟩,
  ⟨2, .zero, .zero, .left, .right⟩,
  ⟨1, .one, .blank, .right, .left⟩,
  ⟨0, .one, .blank, .stay, .left⟩,
  ⟨2, .blank, .one, .stay, .right⟩,
  ⟨6, .one, .zero, .right, .stay⟩,
  ⟨2, .zero, .one, .stay, .stay⟩,
  ⟨0, .one, .one, .left, .stay⟩,
  ⟨2, .zero, .one, .right, .left⟩,
  ⟨2, .one, .zero, .right, .stay⟩,
  ⟨2, .one, .one, .right, .right⟩,
  ⟨2, .blank, .zero, .right, .right⟩,
  ⟨2, .zero, .blank, .left, .stay⟩,
  ⟨6, .one, .one, .stay, .stay⟩,
  ⟨5, .zero, .one, .right, .stay⟩,
  ⟨0, .blank, .one, .left, .left⟩,
  ⟨6, .blank, .blank, .stay, .right⟩,
  ⟨0, .blank, .one, .left, .left⟩,
  ⟨5, .blank, .blank, .left, .left⟩,
  ⟨2, .one, .blank, .left, .right⟩,
  ⟨2, .one, .one, .stay, .stay⟩,
  ⟨2, .one, .zero, .left, .stay⟩,
  ⟨0, .zero, .one, .stay, .right⟩,
  ⟨1, .zero, .blank, .stay, .right⟩,
  ⟨6, .zero, .blank, .right, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
