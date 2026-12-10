import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨2, .one, .one, .right, .right⟩,
  ⟨5, .zero, .zero, .right, .right⟩,
  ⟨3, .blank, .one, .left, .right⟩,
  ⟨4, .zero, .one, .right, .right⟩,
  ⟨2, .zero, .one, .left, .left⟩,
  ⟨4, .zero, .zero, .left, .right⟩,
  ⟨2, .blank, .one, .stay, .left⟩,
  ⟨4, .blank, .one, .right, .right⟩,
  ⟨0, .blank, .blank, .right, .right⟩,
  ⟨2, .blank, .one, .left, .left⟩,
  ⟨2, .zero, .one, .right, .right⟩,
  ⟨4, .zero, .blank, .right, .left⟩,
  ⟨6, .blank, .zero, .left, .right⟩,
  ⟨5, .one, .blank, .stay, .right⟩,
  ⟨4, .one, .blank, .left, .left⟩,
  ⟨5, .blank, .zero, .stay, .left⟩,
  ⟨3, .one, .zero, .right, .left⟩,
  ⟨3, .zero, .zero, .right, .left⟩,
  ⟨1, .blank, .zero, .left, .left⟩,
  ⟨3, .one, .zero, .left, .stay⟩,
  ⟨6, .blank, .zero, .right, .right⟩,
  ⟨0, .blank, .blank, .right, .stay⟩,
  ⟨3, .blank, .zero, .left, .stay⟩,
  ⟨5, .zero, .zero, .right, .stay⟩,
  ⟨2, .blank, .one, .right, .stay⟩,
  ⟨4, .blank, .blank, .left, .stay⟩,
  ⟨2, .zero, .blank, .left, .left⟩,
  ⟨3, .zero, .blank, .left, .stay⟩,
  ⟨3, .one, .zero, .right, .stay⟩,
  ⟨2, .blank, .blank, .right, .left⟩,
  ⟨0, .blank, .blank, .right, .stay⟩,
  ⟨0, .zero, .one, .right, .left⟩,
  ⟨1, .one, .zero, .stay, .stay⟩,
  ⟨6, .zero, .one, .left, .left⟩,
  ⟨5, .blank, .one, .right, .right⟩,
  ⟨4, .one, .blank, .left, .stay⟩,
  ⟨5, .zero, .zero, .stay, .right⟩,
  ⟨0, .blank, .one, .right, .left⟩,
  ⟨4, .one, .zero, .left, .left⟩,
  ⟨1, .blank, .blank, .right, .left⟩,
  ⟨1, .blank, .blank, .right, .right⟩,
  ⟨3, .one, .blank, .stay, .stay⟩,
  ⟨2, .blank, .one, .left, .right⟩,
  ⟨1, .blank, .one, .right, .right⟩,
  ⟨4, .one, .one, .stay, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
