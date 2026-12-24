import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨2, .zero, .one, .stay, .right⟩,
  ⟨5, .blank, .blank, .stay, .stay⟩,
  ⟨4, .one, .blank, .left, .left⟩,
  ⟨5, .one, .blank, .right, .right⟩,
  ⟨2, .blank, .blank, .left, .left⟩,
  ⟨0, .zero, .one, .stay, .right⟩,
  ⟨2, .one, .one, .stay, .right⟩,
  ⟨3, .zero, .blank, .right, .left⟩,
  ⟨1, .one, .zero, .left, .right⟩,
  ⟨0, .zero, .zero, .left, .stay⟩,
  ⟨1, .one, .blank, .left, .right⟩,
  ⟨5, .blank, .zero, .left, .left⟩,
  ⟨0, .one, .one, .left, .right⟩,
  ⟨2, .blank, .blank, .right, .stay⟩,
  ⟨3, .zero, .zero, .right, .left⟩,
  ⟨6, .one, .zero, .right, .left⟩,
  ⟨2, .one, .blank, .stay, .right⟩,
  ⟨5, .blank, .zero, .right, .stay⟩,
  ⟨2, .one, .zero, .right, .right⟩,
  ⟨3, .blank, .zero, .left, .right⟩,
  ⟨5, .one, .blank, .right, .left⟩,
  ⟨4, .zero, .one, .right, .stay⟩,
  ⟨1, .one, .one, .left, .left⟩,
  ⟨1, .blank, .blank, .left, .stay⟩,
  ⟨3, .blank, .one, .left, .right⟩,
  ⟨6, .blank, .zero, .stay, .left⟩,
  ⟨4, .zero, .zero, .stay, .right⟩,
  ⟨1, .one, .blank, .right, .right⟩,
  ⟨0, .zero, .blank, .left, .right⟩,
  ⟨1, .one, .blank, .left, .left⟩,
  ⟨4, .zero, .zero, .left, .right⟩,
  ⟨3, .one, .blank, .left, .stay⟩,
  ⟨4, .one, .one, .right, .left⟩,
  ⟨6, .zero, .blank, .left, .stay⟩,
  ⟨1, .blank, .one, .left, .stay⟩,
  ⟨5, .one, .one, .stay, .right⟩,
  ⟨4, .zero, .blank, .right, .right⟩,
  ⟨0, .blank, .zero, .stay, .stay⟩,
  ⟨0, .one, .one, .stay, .stay⟩,
  ⟨2, .one, .zero, .stay, .stay⟩,
  ⟨1, .one, .one, .right, .left⟩,
  ⟨2, .one, .blank, .stay, .right⟩,
  ⟨4, .one, .zero, .left, .right⟩,
  ⟨2, .blank, .one, .right, .left⟩,
  ⟨4, .zero, .blank, .right, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
