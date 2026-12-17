import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨0, .blank, .one, .right, .stay⟩,
  ⟨0, .blank, .blank, .left, .stay⟩,
  ⟨2, .blank, .one, .stay, .stay⟩,
  ⟨2, .zero, .one, .stay, .right⟩,
  ⟨3, .zero, .one, .right, .stay⟩,
  ⟨4, .one, .blank, .stay, .left⟩,
  ⟨3, .zero, .zero, .stay, .stay⟩,
  ⟨1, .blank, .one, .stay, .left⟩,
  ⟨1, .zero, .zero, .left, .stay⟩,
  ⟨1, .zero, .one, .left, .stay⟩,
  ⟨5, .one, .one, .right, .right⟩,
  ⟨5, .zero, .one, .left, .left⟩,
  ⟨0, .one, .one, .right, .left⟩,
  ⟨1, .one, .one, .stay, .right⟩,
  ⟨2, .zero, .one, .left, .right⟩,
  ⟨4, .one, .blank, .right, .stay⟩,
  ⟨5, .blank, .one, .right, .right⟩,
  ⟨4, .blank, .blank, .left, .left⟩,
  ⟨4, .one, .zero, .stay, .stay⟩,
  ⟨5, .one, .blank, .stay, .right⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨5, .one, .blank, .right, .left⟩,
  ⟨5, .zero, .one, .left, .stay⟩,
  ⟨6, .zero, .one, .right, .stay⟩,
  ⟨3, .blank, .zero, .left, .right⟩,
  ⟨5, .zero, .blank, .right, .stay⟩,
  ⟨6, .zero, .zero, .left, .right⟩,
  ⟨4, .blank, .zero, .left, .right⟩,
  ⟨0, .blank, .zero, .stay, .left⟩,
  ⟨5, .zero, .blank, .right, .stay⟩,
  ⟨6, .one, .blank, .stay, .stay⟩,
  ⟨4, .blank, .blank, .right, .right⟩,
  ⟨0, .blank, .zero, .right, .stay⟩,
  ⟨6, .one, .zero, .right, .left⟩,
  ⟨4, .blank, .zero, .right, .right⟩,
  ⟨4, .zero, .one, .right, .stay⟩,
  ⟨6, .zero, .zero, .right, .right⟩,
  ⟨0, .one, .one, .stay, .left⟩,
  ⟨5, .zero, .blank, .right, .right⟩,
  ⟨2, .one, .blank, .stay, .right⟩,
  ⟨6, .blank, .zero, .left, .right⟩,
  ⟨3, .blank, .blank, .right, .stay⟩,
  ⟨0, .one, .one, .stay, .left⟩,
  ⟨1, .blank, .one, .left, .right⟩,
  ⟨5, .one, .one, .right, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
