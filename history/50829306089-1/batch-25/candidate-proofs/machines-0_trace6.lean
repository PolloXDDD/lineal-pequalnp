import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨1, .blank, .zero, .right, .right⟩,
  ⟨3, .one, .one, .left, .left⟩,
  ⟨5, .zero, .zero, .stay, .stay⟩,
  ⟨4, .one, .blank, .stay, .right⟩,
  ⟨4, .blank, .blank, .left, .stay⟩,
  ⟨5, .zero, .zero, .right, .right⟩,
  ⟨6, .blank, .zero, .stay, .left⟩,
  ⟨5, .zero, .zero, .stay, .stay⟩,
  ⟨4, .blank, .zero, .left, .stay⟩,
  ⟨5, .one, .zero, .stay, .right⟩,
  ⟨5, .one, .one, .right, .right⟩,
  ⟨4, .zero, .blank, .stay, .right⟩,
  ⟨6, .one, .zero, .left, .right⟩,
  ⟨3, .zero, .one, .right, .stay⟩,
  ⟨3, .one, .blank, .right, .left⟩,
  ⟨1, .blank, .zero, .right, .stay⟩,
  ⟨5, .zero, .blank, .left, .right⟩,
  ⟨3, .blank, .blank, .stay, .stay⟩,
  ⟨0, .blank, .one, .stay, .stay⟩,
  ⟨6, .one, .blank, .right, .right⟩,
  ⟨0, .zero, .zero, .right, .stay⟩,
  ⟨6, .one, .zero, .left, .left⟩,
  ⟨1, .zero, .one, .right, .right⟩,
  ⟨4, .blank, .zero, .stay, .stay⟩,
  ⟨2, .zero, .one, .stay, .left⟩,
  ⟨3, .one, .blank, .stay, .stay⟩,
  ⟨2, .one, .blank, .right, .right⟩,
  ⟨5, .blank, .zero, .right, .stay⟩,
  ⟨2, .zero, .zero, .left, .right⟩,
  ⟨0, .blank, .one, .left, .stay⟩,
  ⟨1, .zero, .blank, .stay, .right⟩,
  ⟨0, .blank, .one, .right, .left⟩,
  ⟨5, .blank, .one, .stay, .right⟩,
  ⟨3, .one, .one, .left, .right⟩,
  ⟨1, .zero, .blank, .right, .left⟩,
  ⟨4, .zero, .zero, .left, .right⟩,
  ⟨2, .zero, .zero, .right, .stay⟩,
  ⟨3, .zero, .blank, .left, .right⟩,
  ⟨4, .one, .zero, .stay, .right⟩,
  ⟨5, .zero, .blank, .stay, .stay⟩,
  ⟨4, .one, .one, .right, .left⟩,
  ⟨2, .zero, .one, .right, .stay⟩,
  ⟨0, .one, .one, .left, .left⟩,
  ⟨2, .zero, .one, .right, .right⟩,
  ⟨0, .one, .one, .stay, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
