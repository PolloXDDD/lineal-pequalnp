import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨5, .blank, .zero, .stay, .left⟩,
  ⟨3, .blank, .blank, .left, .left⟩,
  ⟨0, .one, .one, .left, .left⟩,
  ⟨2, .zero, .one, .left, .left⟩,
  ⟨4, .zero, .one, .left, .right⟩,
  ⟨0, .blank, .one, .stay, .stay⟩,
  ⟨6, .one, .blank, .left, .left⟩,
  ⟨3, .blank, .blank, .right, .left⟩,
  ⟨5, .blank, .zero, .stay, .left⟩,
  ⟨1, .one, .one, .left, .left⟩,
  ⟨3, .blank, .zero, .right, .left⟩,
  ⟨0, .blank, .one, .stay, .right⟩,
  ⟨3, .zero, .zero, .left, .left⟩,
  ⟨1, .zero, .blank, .right, .stay⟩,
  ⟨6, .zero, .one, .right, .left⟩,
  ⟨4, .one, .one, .right, .left⟩,
  ⟨0, .blank, .one, .left, .stay⟩,
  ⟨0, .blank, .blank, .left, .right⟩,
  ⟨5, .zero, .zero, .left, .left⟩,
  ⟨4, .one, .one, .stay, .stay⟩,
  ⟨0, .blank, .blank, .stay, .right⟩,
  ⟨0, .one, .blank, .left, .right⟩,
  ⟨2, .one, .one, .right, .stay⟩,
  ⟨3, .one, .one, .stay, .stay⟩,
  ⟨2, .zero, .blank, .left, .left⟩,
  ⟨0, .one, .zero, .right, .left⟩,
  ⟨3, .zero, .one, .left, .stay⟩,
  ⟨5, .blank, .one, .left, .left⟩,
  ⟨1, .blank, .zero, .right, .left⟩,
  ⟨6, .blank, .zero, .left, .stay⟩,
  ⟨3, .zero, .zero, .stay, .stay⟩,
  ⟨4, .blank, .blank, .left, .stay⟩,
  ⟨5, .blank, .one, .stay, .right⟩,
  ⟨5, .one, .one, .right, .right⟩,
  ⟨2, .zero, .zero, .left, .right⟩,
  ⟨5, .blank, .zero, .left, .right⟩,
  ⟨3, .one, .zero, .right, .right⟩,
  ⟨4, .blank, .zero, .right, .right⟩,
  ⟨0, .zero, .zero, .right, .right⟩,
  ⟨2, .blank, .zero, .left, .stay⟩,
  ⟨6, .blank, .zero, .left, .right⟩,
  ⟨1, .blank, .zero, .right, .right⟩,
  ⟨2, .zero, .zero, .left, .stay⟩,
  ⟨4, .zero, .zero, .left, .stay⟩,
  ⟨1, .one, .zero, .left, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
