import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨4, .zero, .zero, .right, .stay⟩,
  ⟨4, .zero, .one, .left, .left⟩,
  ⟨5, .blank, .zero, .right, .right⟩,
  ⟨0, .one, .one, .right, .left⟩,
  ⟨1, .one, .one, .right, .stay⟩,
  ⟨5, .blank, .zero, .left, .right⟩,
  ⟨5, .zero, .one, .left, .right⟩,
  ⟨1, .blank, .zero, .stay, .left⟩,
  ⟨4, .blank, .one, .right, .right⟩,
  ⟨3, .blank, .blank, .right, .stay⟩,
  ⟨6, .blank, .zero, .left, .stay⟩,
  ⟨1, .zero, .zero, .left, .right⟩,
  ⟨3, .one, .one, .stay, .stay⟩,
  ⟨6, .one, .one, .left, .stay⟩,
  ⟨6, .blank, .blank, .left, .left⟩,
  ⟨6, .zero, .one, .right, .right⟩,
  ⟨3, .zero, .one, .stay, .left⟩,
  ⟨1, .blank, .blank, .left, .stay⟩,
  ⟨1, .blank, .blank, .left, .left⟩,
  ⟨2, .blank, .one, .right, .stay⟩,
  ⟨1, .blank, .zero, .stay, .left⟩,
  ⟨2, .blank, .zero, .left, .right⟩,
  ⟨0, .one, .zero, .stay, .right⟩,
  ⟨4, .zero, .one, .right, .stay⟩,
  ⟨0, .one, .zero, .right, .right⟩,
  ⟨6, .one, .blank, .left, .stay⟩,
  ⟨0, .one, .one, .right, .stay⟩,
  ⟨0, .zero, .zero, .right, .stay⟩,
  ⟨4, .one, .one, .left, .left⟩,
  ⟨0, .zero, .one, .right, .right⟩,
  ⟨3, .zero, .zero, .right, .left⟩,
  ⟨2, .one, .blank, .right, .left⟩,
  ⟨3, .zero, .one, .right, .right⟩,
  ⟨0, .blank, .zero, .stay, .stay⟩,
  ⟨2, .blank, .zero, .right, .right⟩,
  ⟨2, .blank, .blank, .left, .right⟩,
  ⟨3, .zero, .one, .right, .left⟩,
  ⟨6, .blank, .one, .right, .left⟩,
  ⟨1, .one, .zero, .right, .left⟩,
  ⟨1, .blank, .blank, .left, .stay⟩,
  ⟨6, .one, .zero, .right, .right⟩,
  ⟨0, .blank, .zero, .right, .left⟩,
  ⟨4, .blank, .zero, .stay, .stay⟩,
  ⟨6, .zero, .one, .left, .stay⟩,
  ⟨6, .blank, .blank, .stay, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
