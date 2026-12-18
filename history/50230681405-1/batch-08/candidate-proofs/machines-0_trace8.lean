import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨3, .blank, .zero, .left, .left⟩,
  ⟨1, .blank, .one, .left, .stay⟩,
  ⟨3, .zero, .zero, .right, .left⟩,
  ⟨4, .blank, .zero, .right, .right⟩,
  ⟨2, .blank, .one, .right, .left⟩,
  ⟨3, .blank, .one, .stay, .left⟩,
  ⟨6, .one, .blank, .left, .stay⟩,
  ⟨2, .blank, .blank, .left, .left⟩,
  ⟨2, .blank, .zero, .stay, .right⟩,
  ⟨0, .one, .one, .right, .right⟩,
  ⟨2, .zero, .blank, .left, .left⟩,
  ⟨1, .zero, .blank, .right, .left⟩,
  ⟨0, .one, .zero, .stay, .left⟩,
  ⟨0, .one, .blank, .stay, .stay⟩,
  ⟨2, .zero, .zero, .right, .stay⟩,
  ⟨5, .blank, .blank, .stay, .right⟩,
  ⟨1, .one, .one, .stay, .right⟩,
  ⟨5, .zero, .zero, .left, .right⟩,
  ⟨4, .zero, .zero, .stay, .left⟩,
  ⟨5, .zero, .one, .right, .left⟩,
  ⟨0, .blank, .blank, .stay, .right⟩,
  ⟨5, .zero, .zero, .stay, .left⟩,
  ⟨1, .blank, .blank, .stay, .right⟩,
  ⟨3, .blank, .zero, .right, .right⟩,
  ⟨4, .blank, .zero, .stay, .stay⟩,
  ⟨1, .zero, .zero, .right, .stay⟩,
  ⟨5, .one, .one, .right, .right⟩,
  ⟨3, .zero, .blank, .left, .stay⟩,
  ⟨6, .one, .one, .stay, .right⟩,
  ⟨2, .blank, .zero, .right, .right⟩,
  ⟨2, .blank, .one, .stay, .stay⟩,
  ⟨3, .zero, .one, .right, .left⟩,
  ⟨6, .blank, .one, .stay, .stay⟩,
  ⟨4, .zero, .blank, .left, .stay⟩,
  ⟨6, .zero, .zero, .right, .left⟩,
  ⟨4, .zero, .zero, .right, .right⟩,
  ⟨2, .one, .blank, .right, .right⟩,
  ⟨6, .blank, .one, .right, .left⟩,
  ⟨1, .one, .zero, .right, .left⟩,
  ⟨6, .one, .zero, .left, .stay⟩,
  ⟨2, .zero, .blank, .right, .left⟩,
  ⟨5, .blank, .blank, .right, .right⟩,
  ⟨3, .one, .blank, .stay, .left⟩,
  ⟨6, .zero, .blank, .left, .stay⟩,
  ⟨2, .blank, .zero, .right, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
