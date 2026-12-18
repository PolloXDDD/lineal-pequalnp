import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨6, .one, .one, .left, .right⟩,
  ⟨4, .one, .blank, .stay, .stay⟩,
  ⟨0, .zero, .blank, .left, .left⟩,
  ⟨0, .blank, .blank, .stay, .stay⟩,
  ⟨2, .zero, .blank, .left, .right⟩,
  ⟨2, .one, .one, .right, .right⟩,
  ⟨0, .blank, .blank, .right, .right⟩,
  ⟨1, .zero, .zero, .stay, .right⟩,
  ⟨4, .one, .one, .right, .left⟩,
  ⟨3, .zero, .blank, .right, .stay⟩,
  ⟨1, .one, .blank, .right, .stay⟩,
  ⟨0, .one, .one, .right, .left⟩,
  ⟨5, .zero, .blank, .stay, .stay⟩,
  ⟨6, .zero, .blank, .stay, .right⟩,
  ⟨4, .zero, .one, .stay, .right⟩,
  ⟨4, .one, .blank, .stay, .right⟩,
  ⟨5, .blank, .blank, .right, .right⟩,
  ⟨1, .blank, .blank, .stay, .left⟩,
  ⟨4, .one, .zero, .left, .stay⟩,
  ⟨5, .one, .zero, .right, .stay⟩,
  ⟨5, .zero, .zero, .right, .stay⟩,
  ⟨1, .one, .zero, .stay, .stay⟩,
  ⟨3, .zero, .blank, .left, .stay⟩,
  ⟨2, .one, .zero, .stay, .left⟩,
  ⟨0, .one, .one, .left, .right⟩,
  ⟨4, .one, .blank, .right, .stay⟩,
  ⟨3, .zero, .one, .right, .right⟩,
  ⟨5, .blank, .zero, .stay, .left⟩,
  ⟨4, .blank, .one, .right, .right⟩,
  ⟨6, .zero, .blank, .stay, .right⟩,
  ⟨5, .one, .one, .right, .left⟩,
  ⟨3, .one, .one, .right, .stay⟩,
  ⟨5, .zero, .zero, .right, .left⟩,
  ⟨1, .one, .blank, .stay, .stay⟩,
  ⟨0, .one, .one, .right, .right⟩,
  ⟨6, .zero, .zero, .right, .stay⟩,
  ⟨1, .one, .blank, .stay, .right⟩,
  ⟨1, .zero, .one, .left, .left⟩,
  ⟨6, .one, .one, .stay, .right⟩,
  ⟨4, .zero, .one, .left, .left⟩,
  ⟨0, .one, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .stay, .right⟩,
  ⟨4, .blank, .one, .stay, .stay⟩,
  ⟨0, .one, .blank, .left, .stay⟩,
  ⟨5, .zero, .blank, .right, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
