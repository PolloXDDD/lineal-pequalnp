import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨3, .one, .blank, .right, .stay⟩,
  ⟨6, .zero, .one, .left, .left⟩,
  ⟨4, .zero, .blank, .left, .left⟩,
  ⟨3, .zero, .one, .left, .left⟩,
  ⟨0, .one, .one, .right, .right⟩,
  ⟨6, .one, .blank, .left, .left⟩,
  ⟨5, .one, .one, .stay, .left⟩,
  ⟨2, .blank, .blank, .right, .right⟩,
  ⟨3, .one, .blank, .right, .stay⟩,
  ⟨2, .blank, .one, .left, .stay⟩,
  ⟨1, .one, .zero, .right, .stay⟩,
  ⟨0, .one, .one, .stay, .left⟩,
  ⟨3, .zero, .zero, .right, .stay⟩,
  ⟨0, .one, .blank, .left, .left⟩,
  ⟨2, .zero, .zero, .stay, .left⟩,
  ⟨6, .blank, .zero, .left, .stay⟩,
  ⟨0, .one, .zero, .left, .right⟩,
  ⟨3, .blank, .zero, .right, .right⟩,
  ⟨1, .zero, .one, .stay, .right⟩,
  ⟨6, .blank, .one, .stay, .left⟩,
  ⟨4, .blank, .zero, .left, .left⟩,
  ⟨1, .blank, .one, .stay, .left⟩,
  ⟨4, .zero, .one, .stay, .stay⟩,
  ⟨0, .blank, .zero, .left, .stay⟩,
  ⟨5, .one, .one, .right, .stay⟩,
  ⟨1, .blank, .one, .stay, .right⟩,
  ⟨5, .one, .zero, .left, .left⟩,
  ⟨3, .one, .blank, .left, .left⟩,
  ⟨2, .zero, .zero, .left, .left⟩,
  ⟨1, .blank, .blank, .left, .right⟩,
  ⟨1, .blank, .one, .right, .left⟩,
  ⟨6, .one, .blank, .right, .right⟩,
  ⟨3, .one, .zero, .stay, .left⟩,
  ⟨4, .blank, .zero, .left, .left⟩,
  ⟨5, .blank, .one, .right, .right⟩,
  ⟨4, .blank, .blank, .left, .left⟩,
  ⟨3, .blank, .one, .left, .right⟩,
  ⟨3, .one, .zero, .stay, .left⟩,
  ⟨3, .one, .zero, .left, .stay⟩,
  ⟨3, .blank, .zero, .left, .stay⟩,
  ⟨2, .one, .zero, .right, .stay⟩,
  ⟨4, .one, .one, .left, .left⟩,
  ⟨3, .one, .blank, .stay, .left⟩,
  ⟨2, .blank, .blank, .right, .stay⟩,
  ⟨2, .blank, .zero, .left, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
