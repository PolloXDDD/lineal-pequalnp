import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨6, .one, .one, .stay, .right⟩,
  ⟨0, .blank, .zero, .right, .right⟩,
  ⟨5, .zero, .zero, .right, .stay⟩,
  ⟨4, .zero, .one, .stay, .left⟩,
  ⟨1, .one, .one, .stay, .left⟩,
  ⟨4, .zero, .one, .right, .right⟩,
  ⟨3, .blank, .one, .left, .left⟩,
  ⟨0, .blank, .zero, .right, .right⟩,
  ⟨2, .one, .zero, .stay, .right⟩,
  ⟨3, .blank, .blank, .left, .left⟩,
  ⟨5, .zero, .one, .right, .stay⟩,
  ⟨0, .zero, .one, .stay, .left⟩,
  ⟨6, .zero, .blank, .left, .left⟩,
  ⟨0, .one, .zero, .left, .left⟩,
  ⟨6, .blank, .one, .left, .left⟩,
  ⟨3, .zero, .one, .stay, .right⟩,
  ⟨1, .blank, .blank, .right, .stay⟩,
  ⟨6, .zero, .one, .right, .right⟩,
  ⟨6, .zero, .one, .right, .right⟩,
  ⟨2, .one, .one, .stay, .left⟩,
  ⟨0, .one, .blank, .left, .stay⟩,
  ⟨1, .one, .zero, .left, .right⟩,
  ⟨1, .blank, .zero, .left, .stay⟩,
  ⟨0, .zero, .one, .right, .stay⟩,
  ⟨3, .blank, .blank, .right, .stay⟩,
  ⟨1, .one, .one, .left, .stay⟩,
  ⟨2, .blank, .one, .left, .left⟩,
  ⟨0, .zero, .zero, .right, .right⟩,
  ⟨5, .zero, .zero, .left, .right⟩,
  ⟨2, .one, .zero, .stay, .left⟩,
  ⟨6, .blank, .one, .right, .stay⟩,
  ⟨0, .blank, .blank, .stay, .stay⟩,
  ⟨4, .blank, .zero, .left, .left⟩,
  ⟨5, .zero, .zero, .stay, .left⟩,
  ⟨6, .one, .zero, .right, .left⟩,
  ⟨3, .one, .one, .right, .left⟩,
  ⟨1, .one, .zero, .stay, .stay⟩,
  ⟨0, .one, .one, .stay, .stay⟩,
  ⟨0, .blank, .blank, .right, .left⟩,
  ⟨1, .blank, .one, .left, .stay⟩,
  ⟨4, .one, .one, .left, .stay⟩,
  ⟨0, .one, .one, .stay, .right⟩,
  ⟨2, .zero, .zero, .left, .left⟩,
  ⟨2, .one, .zero, .stay, .right⟩,
  ⟨2, .blank, .one, .right, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
