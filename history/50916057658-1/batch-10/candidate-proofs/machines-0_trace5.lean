import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨3, .blank, .blank, .stay, .right⟩,
  ⟨0, .zero, .zero, .stay, .left⟩,
  ⟨3, .one, .zero, .left, .stay⟩,
  ⟨6, .blank, .one, .left, .right⟩,
  ⟨4, .zero, .zero, .right, .stay⟩,
  ⟨0, .zero, .blank, .right, .stay⟩,
  ⟨6, .blank, .blank, .right, .left⟩,
  ⟨2, .blank, .one, .right, .stay⟩,
  ⟨1, .zero, .zero, .right, .left⟩,
  ⟨3, .blank, .zero, .stay, .left⟩,
  ⟨3, .blank, .blank, .left, .stay⟩,
  ⟨2, .one, .blank, .left, .left⟩,
  ⟨2, .blank, .zero, .right, .right⟩,
  ⟨2, .blank, .blank, .stay, .left⟩,
  ⟨5, .one, .zero, .stay, .stay⟩,
  ⟨5, .zero, .blank, .stay, .right⟩,
  ⟨6, .one, .blank, .right, .right⟩,
  ⟨1, .one, .blank, .stay, .stay⟩,
  ⟨2, .blank, .zero, .left, .left⟩,
  ⟨2, .one, .one, .right, .stay⟩,
  ⟨1, .zero, .zero, .right, .right⟩,
  ⟨0, .blank, .zero, .stay, .right⟩,
  ⟨1, .zero, .blank, .left, .right⟩,
  ⟨3, .blank, .blank, .stay, .stay⟩,
  ⟨6, .blank, .one, .stay, .left⟩,
  ⟨2, .blank, .blank, .right, .left⟩,
  ⟨5, .zero, .zero, .stay, .stay⟩,
  ⟨0, .blank, .blank, .left, .stay⟩,
  ⟨4, .blank, .zero, .stay, .right⟩,
  ⟨6, .one, .zero, .right, .left⟩,
  ⟨6, .blank, .one, .stay, .stay⟩,
  ⟨6, .one, .blank, .right, .stay⟩,
  ⟨3, .one, .one, .left, .left⟩,
  ⟨1, .one, .blank, .left, .stay⟩,
  ⟨2, .one, .one, .left, .stay⟩,
  ⟨3, .zero, .blank, .left, .right⟩,
  ⟨2, .one, .one, .right, .left⟩,
  ⟨1, .one, .blank, .right, .right⟩,
  ⟨5, .blank, .blank, .stay, .stay⟩,
  ⟨2, .blank, .zero, .left, .left⟩,
  ⟨4, .blank, .blank, .left, .right⟩,
  ⟨1, .one, .zero, .stay, .left⟩,
  ⟨4, .blank, .blank, .right, .left⟩,
  ⟨2, .blank, .zero, .right, .stay⟩,
  ⟨6, .one, .blank, .right, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
