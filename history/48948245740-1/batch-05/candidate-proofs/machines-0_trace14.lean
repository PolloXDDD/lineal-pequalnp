import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨4, .zero, .one, .stay, .left⟩,
  ⟨5, .one, .blank, .left, .left⟩,
  ⟨5, .zero, .zero, .stay, .stay⟩,
  ⟨3, .zero, .one, .stay, .stay⟩,
  ⟨2, .zero, .zero, .stay, .right⟩,
  ⟨6, .blank, .blank, .stay, .right⟩,
  ⟨5, .one, .one, .stay, .left⟩,
  ⟨6, .one, .zero, .right, .stay⟩,
  ⟨1, .blank, .one, .left, .stay⟩,
  ⟨6, .blank, .blank, .right, .left⟩,
  ⟨1, .zero, .blank, .stay, .stay⟩,
  ⟨1, .one, .one, .left, .stay⟩,
  ⟨1, .zero, .zero, .left, .left⟩,
  ⟨4, .blank, .zero, .stay, .right⟩,
  ⟨1, .blank, .zero, .left, .left⟩,
  ⟨6, .blank, .one, .stay, .right⟩,
  ⟨0, .one, .one, .right, .right⟩,
  ⟨4, .blank, .one, .right, .right⟩,
  ⟨0, .blank, .one, .left, .right⟩,
  ⟨2, .zero, .blank, .right, .stay⟩,
  ⟨1, .zero, .blank, .left, .stay⟩,
  ⟨5, .one, .one, .right, .stay⟩,
  ⟨2, .blank, .one, .right, .left⟩,
  ⟨6, .zero, .zero, .right, .right⟩,
  ⟨3, .blank, .zero, .left, .right⟩,
  ⟨1, .blank, .blank, .left, .right⟩,
  ⟨6, .zero, .zero, .left, .right⟩,
  ⟨2, .one, .one, .left, .right⟩,
  ⟨1, .zero, .blank, .left, .right⟩,
  ⟨1, .blank, .zero, .left, .left⟩,
  ⟨5, .blank, .blank, .left, .stay⟩,
  ⟨6, .blank, .zero, .left, .right⟩,
  ⟨6, .one, .blank, .stay, .left⟩,
  ⟨2, .one, .one, .left, .right⟩,
  ⟨3, .zero, .blank, .left, .left⟩,
  ⟨3, .zero, .zero, .right, .stay⟩,
  ⟨4, .blank, .one, .right, .stay⟩,
  ⟨3, .zero, .blank, .right, .right⟩,
  ⟨0, .zero, .one, .stay, .stay⟩,
  ⟨6, .one, .zero, .right, .left⟩,
  ⟨6, .zero, .one, .stay, .right⟩,
  ⟨4, .zero, .zero, .right, .left⟩,
  ⟨6, .one, .blank, .stay, .left⟩,
  ⟨3, .blank, .blank, .right, .stay⟩,
  ⟨0, .one, .zero, .left, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
