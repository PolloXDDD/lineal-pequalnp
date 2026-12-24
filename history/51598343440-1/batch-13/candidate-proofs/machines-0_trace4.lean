import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨0, .one, .blank, .stay, .stay⟩,
  ⟨1, .blank, .blank, .right, .left⟩,
  ⟨2, .one, .one, .right, .stay⟩,
  ⟨0, .zero, .one, .stay, .right⟩,
  ⟨1, .blank, .one, .left, .left⟩,
  ⟨5, .zero, .one, .left, .left⟩,
  ⟨0, .one, .one, .stay, .stay⟩,
  ⟨4, .blank, .zero, .right, .left⟩,
  ⟨4, .one, .one, .stay, .right⟩,
  ⟨6, .zero, .blank, .left, .right⟩,
  ⟨6, .blank, .zero, .stay, .stay⟩,
  ⟨2, .one, .blank, .stay, .right⟩,
  ⟨0, .one, .one, .right, .stay⟩,
  ⟨5, .zero, .zero, .stay, .right⟩,
  ⟨0, .blank, .blank, .left, .right⟩,
  ⟨5, .one, .blank, .stay, .right⟩,
  ⟨0, .one, .one, .right, .left⟩,
  ⟨5, .one, .one, .left, .left⟩,
  ⟨3, .blank, .one, .stay, .stay⟩,
  ⟨1, .blank, .zero, .left, .stay⟩,
  ⟨6, .blank, .zero, .left, .left⟩,
  ⟨1, .blank, .zero, .stay, .right⟩,
  ⟨1, .one, .zero, .right, .stay⟩,
  ⟨1, .zero, .zero, .left, .right⟩,
  ⟨5, .one, .one, .right, .stay⟩,
  ⟨4, .zero, .one, .left, .left⟩,
  ⟨4, .blank, .one, .stay, .right⟩,
  ⟨0, .blank, .zero, .stay, .stay⟩,
  ⟨1, .blank, .blank, .right, .left⟩,
  ⟨5, .blank, .zero, .right, .right⟩,
  ⟨4, .blank, .blank, .stay, .stay⟩,
  ⟨1, .one, .blank, .right, .right⟩,
  ⟨3, .zero, .blank, .left, .stay⟩,
  ⟨4, .blank, .blank, .stay, .left⟩,
  ⟨1, .blank, .one, .stay, .stay⟩,
  ⟨0, .blank, .one, .left, .stay⟩,
  ⟨6, .zero, .blank, .left, .left⟩,
  ⟨1, .zero, .blank, .right, .stay⟩,
  ⟨5, .blank, .blank, .left, .left⟩,
  ⟨2, .one, .one, .stay, .left⟩,
  ⟨0, .zero, .one, .stay, .left⟩,
  ⟨1, .one, .zero, .right, .stay⟩,
  ⟨6, .blank, .blank, .stay, .left⟩,
  ⟨5, .zero, .blank, .right, .stay⟩,
  ⟨1, .zero, .blank, .left, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
