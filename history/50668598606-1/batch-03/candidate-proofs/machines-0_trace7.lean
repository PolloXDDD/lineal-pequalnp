import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨1, .one, .zero, .left, .left⟩,
  ⟨3, .zero, .blank, .stay, .left⟩,
  ⟨2, .blank, .one, .left, .right⟩,
  ⟨1, .blank, .blank, .right, .stay⟩,
  ⟨0, .one, .one, .left, .right⟩,
  ⟨3, .one, .zero, .right, .right⟩,
  ⟨6, .blank, .blank, .left, .stay⟩,
  ⟨3, .blank, .blank, .right, .stay⟩,
  ⟨6, .blank, .blank, .right, .right⟩,
  ⟨3, .zero, .blank, .right, .right⟩,
  ⟨6, .zero, .blank, .right, .right⟩,
  ⟨1, .blank, .blank, .stay, .right⟩,
  ⟨3, .zero, .zero, .right, .stay⟩,
  ⟨6, .zero, .zero, .right, .stay⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨3, .one, .blank, .right, .stay⟩,
  ⟨6, .zero, .blank, .right, .stay⟩,
  ⟨4, .one, .blank, .stay, .left⟩,
  ⟨4, .blank, .one, .left, .right⟩,
  ⟨6, .one, .zero, .left, .left⟩,
  ⟨2, .one, .one, .left, .stay⟩,
  ⟨5, .one, .zero, .left, .left⟩,
  ⟨6, .zero, .zero, .left, .stay⟩,
  ⟨6, .zero, .blank, .right, .right⟩,
  ⟨4, .zero, .zero, .left, .stay⟩,
  ⟨2, .blank, .blank, .stay, .stay⟩,
  ⟨4, .zero, .one, .left, .stay⟩,
  ⟨5, .blank, .one, .left, .stay⟩,
  ⟨4, .zero, .blank, .stay, .left⟩,
  ⟨6, .blank, .zero, .stay, .stay⟩,
  ⟨3, .blank, .blank, .stay, .right⟩,
  ⟨5, .one, .zero, .stay, .left⟩,
  ⟨1, .blank, .one, .stay, .right⟩,
  ⟨1, .blank, .one, .right, .left⟩,
  ⟨3, .one, .one, .left, .stay⟩,
  ⟨0, .zero, .zero, .stay, .right⟩,
  ⟨2, .blank, .one, .left, .right⟩,
  ⟨1, .one, .zero, .stay, .left⟩,
  ⟨6, .one, .zero, .stay, .right⟩,
  ⟨3, .zero, .zero, .left, .right⟩,
  ⟨2, .zero, .one, .stay, .stay⟩,
  ⟨6, .blank, .zero, .right, .right⟩,
  ⟨1, .blank, .one, .right, .right⟩,
  ⟨6, .one, .zero, .right, .stay⟩,
  ⟨0, .blank, .blank, .left, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
