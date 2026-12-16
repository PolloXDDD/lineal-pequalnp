import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨5, .one, .blank, .right, .left⟩,
  ⟨4, .one, .one, .right, .stay⟩,
  ⟨1, .one, .blank, .left, .right⟩,
  ⟨5, .zero, .zero, .left, .right⟩,
  ⟨5, .one, .one, .stay, .left⟩,
  ⟨5, .blank, .blank, .stay, .stay⟩,
  ⟨0, .one, .blank, .left, .right⟩,
  ⟨0, .one, .blank, .left, .stay⟩,
  ⟨6, .zero, .one, .right, .stay⟩,
  ⟨1, .zero, .blank, .left, .stay⟩,
  ⟨5, .zero, .zero, .left, .right⟩,
  ⟨3, .blank, .zero, .right, .left⟩,
  ⟨2, .blank, .one, .right, .stay⟩,
  ⟨1, .zero, .zero, .stay, .right⟩,
  ⟨1, .blank, .zero, .left, .left⟩,
  ⟨0, .blank, .one, .stay, .stay⟩,
  ⟨1, .one, .one, .left, .left⟩,
  ⟨1, .one, .one, .right, .left⟩,
  ⟨2, .zero, .blank, .stay, .stay⟩,
  ⟨2, .zero, .one, .right, .stay⟩,
  ⟨4, .zero, .zero, .left, .right⟩,
  ⟨2, .blank, .blank, .left, .stay⟩,
  ⟨6, .zero, .blank, .left, .stay⟩,
  ⟨3, .zero, .blank, .stay, .right⟩,
  ⟨0, .one, .blank, .right, .left⟩,
  ⟨3, .blank, .blank, .right, .left⟩,
  ⟨0, .one, .blank, .stay, .right⟩,
  ⟨0, .zero, .blank, .stay, .stay⟩,
  ⟨0, .zero, .one, .right, .stay⟩,
  ⟨0, .blank, .blank, .right, .left⟩,
  ⟨4, .one, .blank, .stay, .right⟩,
  ⟨2, .one, .blank, .right, .stay⟩,
  ⟨1, .zero, .one, .right, .stay⟩,
  ⟨5, .blank, .zero, .left, .stay⟩,
  ⟨6, .one, .blank, .stay, .stay⟩,
  ⟨4, .one, .one, .stay, .left⟩,
  ⟨0, .blank, .one, .left, .stay⟩,
  ⟨2, .zero, .one, .stay, .left⟩,
  ⟨1, .zero, .one, .left, .stay⟩,
  ⟨4, .blank, .zero, .left, .stay⟩,
  ⟨3, .blank, .zero, .right, .stay⟩,
  ⟨5, .blank, .one, .right, .right⟩,
  ⟨1, .blank, .blank, .left, .right⟩,
  ⟨5, .zero, .blank, .stay, .right⟩,
  ⟨2, .blank, .zero, .stay, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
