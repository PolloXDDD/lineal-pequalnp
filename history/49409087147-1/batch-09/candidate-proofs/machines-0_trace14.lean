import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨0, .zero, .blank, .left, .right⟩,
  ⟨1, .zero, .blank, .stay, .stay⟩,
  ⟨4, .zero, .zero, .right, .left⟩,
  ⟨2, .zero, .blank, .right, .left⟩,
  ⟨1, .zero, .one, .left, .left⟩,
  ⟨0, .one, .blank, .right, .left⟩,
  ⟨1, .zero, .one, .stay, .right⟩,
  ⟨0, .zero, .one, .right, .stay⟩,
  ⟨2, .one, .one, .left, .right⟩,
  ⟨3, .one, .blank, .right, .left⟩,
  ⟨2, .zero, .one, .stay, .stay⟩,
  ⟨6, .blank, .one, .right, .right⟩,
  ⟨1, .one, .zero, .left, .stay⟩,
  ⟨5, .zero, .blank, .right, .stay⟩,
  ⟨5, .zero, .one, .right, .right⟩,
  ⟨2, .one, .zero, .stay, .right⟩,
  ⟨1, .blank, .blank, .left, .right⟩,
  ⟨2, .zero, .zero, .stay, .left⟩,
  ⟨4, .one, .blank, .stay, .stay⟩,
  ⟨5, .one, .blank, .right, .right⟩,
  ⟨6, .blank, .blank, .stay, .right⟩,
  ⟨6, .blank, .zero, .stay, .right⟩,
  ⟨3, .one, .zero, .left, .right⟩,
  ⟨0, .zero, .one, .left, .left⟩,
  ⟨6, .one, .one, .left, .stay⟩,
  ⟨5, .one, .blank, .right, .stay⟩,
  ⟨1, .zero, .one, .left, .right⟩,
  ⟨1, .zero, .one, .stay, .left⟩,
  ⟨2, .zero, .one, .stay, .stay⟩,
  ⟨0, .blank, .blank, .right, .left⟩,
  ⟨4, .blank, .zero, .stay, .left⟩,
  ⟨4, .one, .one, .stay, .stay⟩,
  ⟨4, .one, .zero, .left, .left⟩,
  ⟨3, .zero, .blank, .right, .right⟩,
  ⟨5, .blank, .blank, .right, .left⟩,
  ⟨5, .blank, .one, .stay, .left⟩,
  ⟨2, .blank, .blank, .left, .left⟩,
  ⟨4, .blank, .blank, .stay, .right⟩,
  ⟨5, .one, .zero, .stay, .left⟩,
  ⟨5, .blank, .one, .left, .right⟩,
  ⟨0, .zero, .blank, .stay, .left⟩,
  ⟨0, .blank, .one, .left, .stay⟩,
  ⟨3, .zero, .one, .stay, .left⟩,
  ⟨3, .zero, .blank, .right, .left⟩,
  ⟨0, .one, .one, .right, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
