import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨4, .blank, .one, .stay, .left⟩,
  ⟨0, .one, .blank, .stay, .right⟩,
  ⟨2, .zero, .blank, .right, .left⟩,
  ⟨3, .blank, .zero, .right, .left⟩,
  ⟨5, .zero, .one, .right, .left⟩,
  ⟨5, .blank, .one, .left, .right⟩,
  ⟨3, .zero, .zero, .right, .left⟩,
  ⟨1, .one, .one, .stay, .left⟩,
  ⟨2, .one, .zero, .right, .left⟩,
  ⟨6, .blank, .blank, .right, .left⟩,
  ⟨6, .one, .one, .right, .left⟩,
  ⟨1, .one, .zero, .left, .left⟩,
  ⟨0, .one, .zero, .right, .left⟩,
  ⟨2, .zero, .blank, .stay, .left⟩,
  ⟨5, .one, .one, .right, .right⟩,
  ⟨5, .zero, .blank, .stay, .right⟩,
  ⟨0, .blank, .blank, .stay, .left⟩,
  ⟨2, .zero, .zero, .stay, .right⟩,
  ⟨3, .zero, .blank, .right, .left⟩,
  ⟨0, .blank, .one, .right, .left⟩,
  ⟨0, .zero, .zero, .right, .stay⟩,
  ⟨0, .one, .blank, .right, .left⟩,
  ⟨5, .blank, .one, .right, .right⟩,
  ⟨3, .zero, .blank, .right, .right⟩,
  ⟨2, .one, .zero, .stay, .stay⟩,
  ⟨0, .one, .blank, .left, .left⟩,
  ⟨4, .one, .one, .right, .stay⟩,
  ⟨6, .one, .blank, .right, .left⟩,
  ⟨4, .blank, .zero, .right, .stay⟩,
  ⟨4, .blank, .one, .stay, .stay⟩,
  ⟨1, .one, .blank, .stay, .stay⟩,
  ⟨2, .one, .zero, .right, .left⟩,
  ⟨0, .blank, .blank, .right, .right⟩,
  ⟨6, .zero, .blank, .left, .stay⟩,
  ⟨6, .zero, .one, .right, .left⟩,
  ⟨0, .one, .one, .left, .left⟩,
  ⟨1, .zero, .blank, .right, .left⟩,
  ⟨5, .zero, .zero, .stay, .stay⟩,
  ⟨3, .one, .one, .right, .stay⟩,
  ⟨0, .blank, .zero, .left, .right⟩,
  ⟨2, .one, .zero, .left, .left⟩,
  ⟨1, .zero, .blank, .left, .stay⟩,
  ⟨6, .blank, .zero, .left, .right⟩,
  ⟨0, .blank, .blank, .right, .left⟩,
  ⟨2, .blank, .one, .stay, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
