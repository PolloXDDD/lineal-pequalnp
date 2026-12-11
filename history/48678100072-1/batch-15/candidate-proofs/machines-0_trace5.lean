import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨0, .blank, .zero, .right, .right⟩,
  ⟨4, .zero, .zero, .left, .right⟩,
  ⟨0, .blank, .blank, .stay, .right⟩,
  ⟨1, .one, .one, .stay, .right⟩,
  ⟨1, .one, .zero, .left, .left⟩,
  ⟨3, .blank, .one, .left, .right⟩,
  ⟨0, .one, .zero, .right, .right⟩,
  ⟨1, .zero, .zero, .stay, .left⟩,
  ⟨2, .zero, .blank, .stay, .stay⟩,
  ⟨2, .zero, .zero, .stay, .stay⟩,
  ⟨3, .blank, .one, .right, .stay⟩,
  ⟨2, .one, .zero, .stay, .stay⟩,
  ⟨6, .one, .zero, .stay, .left⟩,
  ⟨1, .one, .one, .left, .right⟩,
  ⟨5, .one, .zero, .left, .left⟩,
  ⟨4, .blank, .blank, .stay, .stay⟩,
  ⟨2, .zero, .zero, .left, .stay⟩,
  ⟨4, .zero, .zero, .left, .right⟩,
  ⟨0, .zero, .blank, .left, .stay⟩,
  ⟨3, .blank, .blank, .right, .stay⟩,
  ⟨4, .one, .one, .right, .stay⟩,
  ⟨3, .one, .blank, .right, .left⟩,
  ⟨5, .blank, .one, .right, .left⟩,
  ⟨2, .zero, .zero, .stay, .stay⟩,
  ⟨3, .blank, .blank, .left, .right⟩,
  ⟨1, .one, .blank, .left, .stay⟩,
  ⟨0, .blank, .zero, .right, .stay⟩,
  ⟨6, .zero, .one, .left, .left⟩,
  ⟨3, .zero, .zero, .stay, .right⟩,
  ⟨0, .blank, .blank, .stay, .stay⟩,
  ⟨2, .zero, .blank, .right, .right⟩,
  ⟨5, .blank, .one, .right, .right⟩,
  ⟨3, .one, .zero, .left, .right⟩,
  ⟨2, .one, .one, .stay, .left⟩,
  ⟨2, .blank, .blank, .left, .left⟩,
  ⟨6, .zero, .zero, .stay, .right⟩,
  ⟨5, .one, .zero, .right, .stay⟩,
  ⟨0, .one, .zero, .right, .left⟩,
  ⟨5, .zero, .one, .stay, .right⟩,
  ⟨1, .zero, .blank, .stay, .right⟩,
  ⟨6, .zero, .blank, .right, .stay⟩,
  ⟨2, .blank, .zero, .left, .right⟩,
  ⟨2, .one, .blank, .left, .right⟩,
  ⟨4, .blank, .blank, .left, .left⟩,
  ⟨5, .zero, .one, .stay, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
