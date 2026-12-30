import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨5, .blank, .one, .right, .right⟩,
  ⟨3, .blank, .zero, .right, .stay⟩,
  ⟨4, .one, .blank, .stay, .stay⟩,
  ⟨4, .one, .zero, .right, .right⟩,
  ⟨0, .one, .blank, .left, .right⟩,
  ⟨4, .blank, .zero, .stay, .stay⟩,
  ⟨5, .zero, .one, .right, .right⟩,
  ⟨1, .one, .zero, .left, .left⟩,
  ⟨2, .zero, .zero, .stay, .right⟩,
  ⟨1, .blank, .one, .left, .left⟩,
  ⟨0, .blank, .blank, .right, .right⟩,
  ⟨1, .zero, .blank, .stay, .stay⟩,
  ⟨2, .blank, .one, .stay, .stay⟩,
  ⟨5, .zero, .zero, .right, .stay⟩,
  ⟨6, .blank, .one, .right, .left⟩,
  ⟨1, .one, .blank, .stay, .left⟩,
  ⟨6, .blank, .blank, .right, .right⟩,
  ⟨2, .zero, .blank, .left, .right⟩,
  ⟨1, .one, .one, .left, .right⟩,
  ⟨1, .zero, .one, .left, .left⟩,
  ⟨0, .zero, .blank, .left, .right⟩,
  ⟨4, .zero, .blank, .stay, .right⟩,
  ⟨2, .one, .blank, .left, .stay⟩,
  ⟨3, .zero, .blank, .left, .right⟩,
  ⟨5, .blank, .one, .stay, .right⟩,
  ⟨6, .blank, .blank, .right, .right⟩,
  ⟨2, .one, .blank, .right, .stay⟩,
  ⟨4, .blank, .one, .right, .stay⟩,
  ⟨5, .zero, .one, .right, .left⟩,
  ⟨6, .zero, .one, .right, .stay⟩,
  ⟨1, .one, .one, .stay, .right⟩,
  ⟨3, .zero, .zero, .right, .stay⟩,
  ⟨2, .one, .blank, .stay, .left⟩,
  ⟨0, .one, .blank, .stay, .stay⟩,
  ⟨5, .zero, .one, .left, .right⟩,
  ⟨0, .blank, .zero, .right, .left⟩,
  ⟨5, .one, .zero, .right, .right⟩,
  ⟨5, .zero, .zero, .right, .left⟩,
  ⟨1, .blank, .zero, .right, .stay⟩,
  ⟨3, .one, .one, .stay, .stay⟩,
  ⟨5, .zero, .blank, .right, .right⟩,
  ⟨2, .one, .one, .right, .right⟩,
  ⟨2, .one, .blank, .left, .stay⟩,
  ⟨1, .one, .one, .stay, .right⟩,
  ⟨0, .zero, .blank, .left, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
