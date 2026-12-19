import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨5, .zero, .zero, .stay, .left⟩,
  ⟨0, .blank, .one, .right, .right⟩,
  ⟨2, .blank, .one, .stay, .stay⟩,
  ⟨0, .zero, .one, .left, .right⟩,
  ⟨5, .one, .zero, .right, .right⟩,
  ⟨2, .one, .blank, .right, .right⟩,
  ⟨3, .blank, .blank, .stay, .left⟩,
  ⟨0, .one, .zero, .stay, .stay⟩,
  ⟨6, .blank, .zero, .stay, .right⟩,
  ⟨1, .blank, .blank, .right, .right⟩,
  ⟨5, .zero, .blank, .stay, .right⟩,
  ⟨4, .one, .blank, .left, .stay⟩,
  ⟨2, .one, .one, .stay, .right⟩,
  ⟨0, .blank, .one, .stay, .right⟩,
  ⟨2, .blank, .one, .left, .right⟩,
  ⟨3, .zero, .one, .left, .stay⟩,
  ⟨2, .one, .one, .stay, .right⟩,
  ⟨4, .zero, .one, .right, .right⟩,
  ⟨5, .zero, .one, .left, .stay⟩,
  ⟨0, .zero, .one, .stay, .stay⟩,
  ⟨0, .blank, .zero, .right, .right⟩,
  ⟨4, .one, .blank, .left, .left⟩,
  ⟨1, .blank, .zero, .left, .left⟩,
  ⟨0, .blank, .blank, .right, .left⟩,
  ⟨5, .zero, .zero, .left, .right⟩,
  ⟨5, .one, .blank, .right, .right⟩,
  ⟨4, .one, .blank, .right, .stay⟩,
  ⟨0, .one, .zero, .left, .right⟩,
  ⟨5, .zero, .blank, .right, .stay⟩,
  ⟨4, .one, .one, .stay, .right⟩,
  ⟨1, .one, .one, .left, .stay⟩,
  ⟨3, .zero, .zero, .left, .left⟩,
  ⟨4, .one, .blank, .stay, .right⟩,
  ⟨4, .blank, .zero, .stay, .right⟩,
  ⟨0, .zero, .zero, .stay, .right⟩,
  ⟨1, .one, .one, .right, .left⟩,
  ⟨6, .blank, .one, .right, .stay⟩,
  ⟨0, .one, .zero, .stay, .left⟩,
  ⟨0, .blank, .blank, .right, .right⟩,
  ⟨5, .zero, .blank, .right, .stay⟩,
  ⟨6, .zero, .zero, .right, .left⟩,
  ⟨2, .zero, .one, .left, .left⟩,
  ⟨0, .one, .blank, .stay, .stay⟩,
  ⟨3, .one, .zero, .left, .right⟩,
  ⟨1, .zero, .one, .right, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
