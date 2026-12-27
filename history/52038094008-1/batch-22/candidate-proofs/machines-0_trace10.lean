import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨6, .blank, .one, .stay, .right⟩,
  ⟨3, .one, .zero, .stay, .right⟩,
  ⟨0, .one, .one, .left, .stay⟩,
  ⟨0, .zero, .one, .stay, .stay⟩,
  ⟨3, .blank, .blank, .left, .stay⟩,
  ⟨2, .one, .one, .right, .stay⟩,
  ⟨4, .blank, .zero, .stay, .stay⟩,
  ⟨3, .zero, .zero, .right, .stay⟩,
  ⟨3, .zero, .blank, .right, .stay⟩,
  ⟨0, .zero, .blank, .right, .left⟩,
  ⟨0, .one, .blank, .left, .stay⟩,
  ⟨5, .blank, .blank, .stay, .right⟩,
  ⟨2, .zero, .zero, .right, .stay⟩,
  ⟨6, .zero, .zero, .left, .left⟩,
  ⟨2, .one, .one, .left, .left⟩,
  ⟨2, .zero, .blank, .stay, .left⟩,
  ⟨3, .one, .blank, .stay, .left⟩,
  ⟨4, .one, .blank, .right, .right⟩,
  ⟨6, .blank, .zero, .left, .stay⟩,
  ⟨2, .one, .zero, .left, .stay⟩,
  ⟨3, .blank, .one, .stay, .stay⟩,
  ⟨3, .blank, .one, .right, .stay⟩,
  ⟨2, .zero, .one, .left, .stay⟩,
  ⟨5, .zero, .blank, .right, .left⟩,
  ⟨0, .zero, .one, .right, .stay⟩,
  ⟨6, .one, .zero, .left, .left⟩,
  ⟨0, .blank, .one, .right, .right⟩,
  ⟨6, .zero, .zero, .right, .left⟩,
  ⟨3, .blank, .zero, .left, .left⟩,
  ⟨4, .zero, .one, .right, .left⟩,
  ⟨1, .one, .one, .left, .left⟩,
  ⟨2, .blank, .blank, .stay, .right⟩,
  ⟨6, .blank, .one, .left, .right⟩,
  ⟨2, .zero, .blank, .left, .right⟩,
  ⟨4, .zero, .one, .right, .left⟩,
  ⟨0, .one, .one, .left, .left⟩,
  ⟨3, .blank, .blank, .right, .stay⟩,
  ⟨2, .one, .one, .left, .left⟩,
  ⟨1, .zero, .zero, .stay, .left⟩,
  ⟨3, .one, .blank, .right, .right⟩,
  ⟨3, .zero, .blank, .stay, .stay⟩,
  ⟨6, .one, .zero, .left, .right⟩,
  ⟨6, .blank, .blank, .stay, .right⟩,
  ⟨1, .one, .zero, .right, .left⟩,
  ⟨5, .zero, .one, .right, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
