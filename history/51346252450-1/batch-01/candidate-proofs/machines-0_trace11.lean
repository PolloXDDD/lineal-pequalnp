import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨3, .zero, .one, .stay, .right⟩,
  ⟨1, .zero, .zero, .right, .left⟩,
  ⟨0, .one, .zero, .right, .right⟩,
  ⟨1, .blank, .zero, .right, .right⟩,
  ⟨5, .one, .one, .right, .stay⟩,
  ⟨5, .blank, .zero, .right, .stay⟩,
  ⟨0, .blank, .zero, .right, .right⟩,
  ⟨0, .zero, .one, .left, .left⟩,
  ⟨4, .zero, .zero, .left, .stay⟩,
  ⟨6, .zero, .zero, .left, .left⟩,
  ⟨2, .one, .zero, .left, .right⟩,
  ⟨0, .zero, .blank, .right, .right⟩,
  ⟨2, .one, .one, .right, .left⟩,
  ⟨5, .zero, .one, .stay, .right⟩,
  ⟨4, .one, .zero, .left, .left⟩,
  ⟨0, .zero, .blank, .left, .stay⟩,
  ⟨2, .one, .one, .left, .left⟩,
  ⟨6, .blank, .blank, .right, .right⟩,
  ⟨1, .zero, .one, .left, .left⟩,
  ⟨0, .zero, .blank, .left, .stay⟩,
  ⟨4, .blank, .blank, .stay, .right⟩,
  ⟨2, .one, .one, .right, .left⟩,
  ⟨6, .zero, .zero, .right, .right⟩,
  ⟨1, .zero, .zero, .stay, .right⟩,
  ⟨4, .blank, .blank, .stay, .left⟩,
  ⟨6, .blank, .blank, .right, .stay⟩,
  ⟨5, .blank, .one, .stay, .left⟩,
  ⟨4, .one, .one, .stay, .left⟩,
  ⟨3, .zero, .zero, .right, .stay⟩,
  ⟨0, .blank, .blank, .left, .right⟩,
  ⟨2, .blank, .zero, .right, .stay⟩,
  ⟨6, .zero, .one, .right, .right⟩,
  ⟨1, .blank, .blank, .left, .left⟩,
  ⟨3, .zero, .zero, .right, .right⟩,
  ⟨1, .zero, .zero, .right, .stay⟩,
  ⟨3, .zero, .zero, .left, .stay⟩,
  ⟨1, .zero, .blank, .left, .right⟩,
  ⟨4, .blank, .one, .left, .stay⟩,
  ⟨5, .blank, .blank, .stay, .stay⟩,
  ⟨1, .zero, .blank, .left, .left⟩,
  ⟨3, .blank, .blank, .stay, .left⟩,
  ⟨5, .blank, .zero, .stay, .left⟩,
  ⟨5, .one, .blank, .right, .right⟩,
  ⟨1, .blank, .zero, .right, .stay⟩,
  ⟨0, .one, .one, .stay, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
