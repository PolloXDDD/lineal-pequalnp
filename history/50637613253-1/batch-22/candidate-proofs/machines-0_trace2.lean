import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨2, .blank, .zero, .stay, .right⟩,
  ⟨6, .zero, .blank, .stay, .right⟩,
  ⟨6, .blank, .zero, .stay, .left⟩,
  ⟨4, .zero, .blank, .right, .left⟩,
  ⟨6, .one, .zero, .right, .right⟩,
  ⟨0, .zero, .blank, .right, .right⟩,
  ⟨4, .zero, .zero, .right, .right⟩,
  ⟨5, .zero, .blank, .stay, .stay⟩,
  ⟨4, .blank, .zero, .left, .stay⟩,
  ⟨1, .one, .zero, .stay, .left⟩,
  ⟨4, .zero, .zero, .left, .stay⟩,
  ⟨5, .blank, .blank, .right, .stay⟩,
  ⟨2, .one, .blank, .right, .left⟩,
  ⟨6, .zero, .zero, .right, .stay⟩,
  ⟨6, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .one, .stay, .right⟩,
  ⟨0, .zero, .one, .right, .right⟩,
  ⟨0, .zero, .zero, .stay, .right⟩,
  ⟨5, .one, .one, .left, .right⟩,
  ⟨1, .blank, .blank, .stay, .right⟩,
  ⟨1, .zero, .one, .right, .right⟩,
  ⟨0, .one, .blank, .stay, .left⟩,
  ⟨3, .one, .one, .stay, .stay⟩,
  ⟨2, .zero, .zero, .right, .right⟩,
  ⟨6, .zero, .one, .right, .right⟩,
  ⟨4, .one, .one, .left, .stay⟩,
  ⟨5, .zero, .blank, .left, .stay⟩,
  ⟨5, .zero, .blank, .right, .right⟩,
  ⟨0, .zero, .zero, .right, .stay⟩,
  ⟨3, .one, .one, .right, .left⟩,
  ⟨6, .one, .blank, .left, .right⟩,
  ⟨4, .zero, .zero, .stay, .right⟩,
  ⟨0, .blank, .one, .stay, .left⟩,
  ⟨6, .zero, .one, .left, .right⟩,
  ⟨2, .blank, .blank, .right, .stay⟩,
  ⟨5, .zero, .one, .stay, .right⟩,
  ⟨4, .zero, .blank, .left, .right⟩,
  ⟨0, .one, .zero, .right, .right⟩,
  ⟨4, .one, .zero, .right, .left⟩,
  ⟨5, .one, .blank, .stay, .left⟩,
  ⟨4, .zero, .zero, .right, .right⟩,
  ⟨2, .zero, .blank, .stay, .stay⟩,
  ⟨3, .zero, .blank, .stay, .right⟩,
  ⟨0, .zero, .blank, .right, .left⟩,
  ⟨1, .zero, .zero, .stay, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
