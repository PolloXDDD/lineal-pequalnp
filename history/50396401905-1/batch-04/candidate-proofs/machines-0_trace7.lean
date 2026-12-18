import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨1, .blank, .one, .right, .right⟩,
  ⟨2, .one, .zero, .left, .left⟩,
  ⟨1, .blank, .blank, .left, .right⟩,
  ⟨1, .zero, .blank, .left, .stay⟩,
  ⟨3, .one, .zero, .right, .stay⟩,
  ⟨6, .zero, .blank, .right, .right⟩,
  ⟨4, .zero, .zero, .left, .left⟩,
  ⟨0, .blank, .zero, .stay, .stay⟩,
  ⟨3, .blank, .blank, .right, .stay⟩,
  ⟨5, .one, .zero, .left, .right⟩,
  ⟨3, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .right⟩,
  ⟨6, .blank, .one, .left, .left⟩,
  ⟨3, .zero, .one, .right, .right⟩,
  ⟨6, .one, .zero, .right, .stay⟩,
  ⟨0, .blank, .blank, .right, .stay⟩,
  ⟨2, .blank, .blank, .left, .right⟩,
  ⟨6, .blank, .blank, .stay, .left⟩,
  ⟨6, .blank, .one, .right, .stay⟩,
  ⟨3, .one, .zero, .right, .stay⟩,
  ⟨1, .zero, .zero, .stay, .right⟩,
  ⟨5, .zero, .blank, .stay, .right⟩,
  ⟨1, .blank, .zero, .left, .stay⟩,
  ⟨1, .one, .one, .stay, .stay⟩,
  ⟨4, .blank, .one, .right, .stay⟩,
  ⟨0, .blank, .one, .left, .right⟩,
  ⟨4, .blank, .one, .left, .left⟩,
  ⟨2, .blank, .one, .right, .left⟩,
  ⟨0, .blank, .one, .right, .left⟩,
  ⟨0, .blank, .blank, .left, .stay⟩,
  ⟨1, .zero, .zero, .stay, .stay⟩,
  ⟨6, .zero, .zero, .stay, .right⟩,
  ⟨6, .zero, .blank, .right, .left⟩,
  ⟨1, .blank, .blank, .right, .stay⟩,
  ⟨4, .blank, .blank, .right, .stay⟩,
  ⟨4, .one, .blank, .right, .right⟩,
  ⟨0, .one, .zero, .right, .left⟩,
  ⟨2, .blank, .zero, .stay, .right⟩,
  ⟨6, .one, .blank, .left, .left⟩,
  ⟨1, .zero, .blank, .right, .right⟩,
  ⟨4, .one, .zero, .right, .stay⟩,
  ⟨5, .blank, .zero, .right, .right⟩,
  ⟨0, .zero, .blank, .left, .right⟩,
  ⟨3, .zero, .zero, .right, .stay⟩,
  ⟨0, .zero, .zero, .right, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
