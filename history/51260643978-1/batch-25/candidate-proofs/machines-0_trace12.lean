import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨2, .zero, .blank, .stay, .left⟩,
  ⟨0, .one, .blank, .stay, .right⟩,
  ⟨2, .zero, .one, .stay, .right⟩,
  ⟨1, .one, .blank, .left, .stay⟩,
  ⟨3, .blank, .zero, .stay, .stay⟩,
  ⟨6, .blank, .one, .right, .right⟩,
  ⟨4, .one, .zero, .left, .right⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨2, .one, .zero, .left, .right⟩,
  ⟨6, .one, .blank, .stay, .left⟩,
  ⟨5, .one, .blank, .left, .stay⟩,
  ⟨1, .blank, .zero, .left, .stay⟩,
  ⟨1, .one, .one, .stay, .right⟩,
  ⟨2, .zero, .one, .left, .right⟩,
  ⟨6, .zero, .blank, .left, .right⟩,
  ⟨0, .one, .zero, .left, .left⟩,
  ⟨2, .zero, .zero, .left, .right⟩,
  ⟨3, .one, .zero, .stay, .left⟩,
  ⟨2, .zero, .one, .right, .left⟩,
  ⟨4, .zero, .blank, .stay, .stay⟩,
  ⟨1, .one, .one, .right, .right⟩,
  ⟨3, .one, .blank, .left, .left⟩,
  ⟨2, .zero, .blank, .left, .left⟩,
  ⟨3, .one, .one, .left, .left⟩,
  ⟨2, .zero, .one, .stay, .left⟩,
  ⟨6, .zero, .one, .left, .stay⟩,
  ⟨0, .zero, .zero, .left, .right⟩,
  ⟨3, .one, .zero, .left, .stay⟩,
  ⟨6, .one, .zero, .left, .stay⟩,
  ⟨2, .blank, .one, .right, .left⟩,
  ⟨1, .zero, .one, .right, .stay⟩,
  ⟨4, .blank, .one, .right, .left⟩,
  ⟨3, .zero, .one, .right, .stay⟩,
  ⟨3, .zero, .blank, .stay, .right⟩,
  ⟨5, .one, .one, .stay, .left⟩,
  ⟨0, .zero, .one, .stay, .left⟩,
  ⟨1, .one, .zero, .right, .stay⟩,
  ⟨3, .zero, .zero, .left, .right⟩,
  ⟨5, .zero, .zero, .left, .right⟩,
  ⟨0, .zero, .blank, .stay, .right⟩,
  ⟨4, .one, .blank, .stay, .stay⟩,
  ⟨3, .one, .zero, .right, .left⟩,
  ⟨1, .blank, .zero, .left, .right⟩,
  ⟨2, .zero, .zero, .stay, .stay⟩,
  ⟨3, .one, .one, .stay, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
