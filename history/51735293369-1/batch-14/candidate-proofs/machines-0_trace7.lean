import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨5, .blank, .blank, .right, .right⟩,
  ⟨0, .blank, .one, .right, .right⟩,
  ⟨0, .zero, .zero, .right, .stay⟩,
  ⟨3, .one, .blank, .right, .left⟩,
  ⟨1, .zero, .one, .right, .left⟩,
  ⟨6, .one, .zero, .left, .stay⟩,
  ⟨4, .one, .blank, .right, .left⟩,
  ⟨2, .blank, .blank, .stay, .stay⟩,
  ⟨2, .one, .one, .stay, .stay⟩,
  ⟨6, .zero, .zero, .stay, .left⟩,
  ⟨1, .one, .blank, .left, .right⟩,
  ⟨1, .blank, .one, .right, .stay⟩,
  ⟨2, .blank, .zero, .right, .right⟩,
  ⟨0, .blank, .zero, .stay, .stay⟩,
  ⟨0, .blank, .blank, .right, .left⟩,
  ⟨2, .blank, .blank, .left, .right⟩,
  ⟨3, .one, .blank, .left, .stay⟩,
  ⟨6, .one, .zero, .stay, .right⟩,
  ⟨0, .one, .zero, .stay, .left⟩,
  ⟨5, .one, .blank, .right, .left⟩,
  ⟨4, .one, .blank, .stay, .right⟩,
  ⟨1, .one, .zero, .right, .left⟩,
  ⟨0, .one, .one, .stay, .stay⟩,
  ⟨2, .zero, .blank, .left, .stay⟩,
  ⟨1, .zero, .zero, .left, .left⟩,
  ⟨2, .blank, .blank, .left, .stay⟩,
  ⟨2, .one, .blank, .right, .right⟩,
  ⟨4, .one, .one, .left, .stay⟩,
  ⟨4, .one, .one, .right, .left⟩,
  ⟨6, .one, .blank, .stay, .left⟩,
  ⟨0, .one, .blank, .right, .stay⟩,
  ⟨1, .one, .one, .stay, .stay⟩,
  ⟨1, .blank, .zero, .stay, .stay⟩,
  ⟨0, .one, .one, .left, .right⟩,
  ⟨4, .blank, .zero, .right, .stay⟩,
  ⟨5, .blank, .one, .left, .stay⟩,
  ⟨1, .zero, .one, .left, .left⟩,
  ⟨5, .one, .blank, .right, .right⟩,
  ⟨3, .zero, .one, .right, .right⟩,
  ⟨5, .blank, .zero, .right, .left⟩,
  ⟨6, .zero, .zero, .right, .stay⟩,
  ⟨6, .one, .one, .stay, .stay⟩,
  ⟨3, .blank, .zero, .stay, .right⟩,
  ⟨5, .zero, .zero, .stay, .right⟩,
  ⟨4, .zero, .zero, .right, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
