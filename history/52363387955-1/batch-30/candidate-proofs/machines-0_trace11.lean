import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨5, .blank, .one, .left, .right⟩,
  ⟨3, .one, .zero, .left, .stay⟩,
  ⟨5, .blank, .blank, .stay, .left⟩,
  ⟨0, .one, .zero, .stay, .left⟩,
  ⟨2, .blank, .one, .right, .stay⟩,
  ⟨0, .zero, .blank, .left, .right⟩,
  ⟨5, .one, .blank, .stay, .left⟩,
  ⟨6, .zero, .blank, .stay, .stay⟩,
  ⟨0, .zero, .zero, .right, .left⟩,
  ⟨0, .one, .zero, .left, .right⟩,
  ⟨6, .blank, .one, .left, .stay⟩,
  ⟨4, .one, .zero, .left, .left⟩,
  ⟨1, .one, .blank, .stay, .stay⟩,
  ⟨4, .blank, .blank, .stay, .left⟩,
  ⟨5, .zero, .one, .right, .stay⟩,
  ⟨2, .one, .one, .right, .stay⟩,
  ⟨5, .zero, .zero, .left, .right⟩,
  ⟨6, .blank, .blank, .right, .right⟩,
  ⟨0, .blank, .blank, .stay, .left⟩,
  ⟨5, .one, .zero, .right, .stay⟩,
  ⟨4, .blank, .zero, .left, .stay⟩,
  ⟨5, .zero, .one, .stay, .stay⟩,
  ⟨5, .zero, .one, .stay, .right⟩,
  ⟨3, .blank, .zero, .right, .right⟩,
  ⟨5, .one, .zero, .right, .left⟩,
  ⟨3, .one, .zero, .stay, .right⟩,
  ⟨2, .zero, .one, .right, .right⟩,
  ⟨6, .zero, .zero, .right, .stay⟩,
  ⟨2, .blank, .zero, .left, .right⟩,
  ⟨1, .one, .one, .left, .stay⟩,
  ⟨1, .zero, .zero, .left, .stay⟩,
  ⟨1, .one, .blank, .stay, .right⟩,
  ⟨2, .blank, .blank, .stay, .stay⟩,
  ⟨1, .one, .one, .stay, .right⟩,
  ⟨5, .zero, .one, .right, .left⟩,
  ⟨3, .zero, .zero, .left, .left⟩,
  ⟨2, .zero, .one, .right, .left⟩,
  ⟨1, .one, .one, .stay, .stay⟩,
  ⟨5, .one, .one, .stay, .right⟩,
  ⟨6, .zero, .blank, .stay, .right⟩,
  ⟨4, .zero, .blank, .right, .stay⟩,
  ⟨6, .blank, .blank, .left, .left⟩,
  ⟨1, .one, .zero, .stay, .left⟩,
  ⟨4, .zero, .zero, .left, .left⟩,
  ⟨1, .zero, .blank, .right, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
