import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨0, .blank, .zero, .left, .left⟩,
  ⟨4, .blank, .one, .left, .right⟩,
  ⟨3, .blank, .zero, .right, .right⟩,
  ⟨5, .one, .zero, .right, .right⟩,
  ⟨0, .one, .one, .stay, .left⟩,
  ⟨6, .blank, .zero, .right, .left⟩,
  ⟨2, .zero, .zero, .right, .right⟩,
  ⟨5, .zero, .blank, .left, .right⟩,
  ⟨6, .zero, .zero, .left, .left⟩,
  ⟨2, .one, .zero, .stay, .right⟩,
  ⟨4, .one, .zero, .stay, .right⟩,
  ⟨3, .blank, .blank, .left, .right⟩,
  ⟨3, .blank, .one, .right, .left⟩,
  ⟨1, .one, .zero, .left, .stay⟩,
  ⟨0, .zero, .blank, .right, .stay⟩,
  ⟨3, .one, .zero, .right, .right⟩,
  ⟨0, .one, .zero, .right, .right⟩,
  ⟨0, .one, .zero, .stay, .stay⟩,
  ⟨1, .one, .one, .stay, .stay⟩,
  ⟨3, .one, .zero, .left, .stay⟩,
  ⟨5, .blank, .one, .stay, .left⟩,
  ⟨6, .blank, .zero, .stay, .stay⟩,
  ⟨6, .zero, .one, .right, .stay⟩,
  ⟨2, .one, .zero, .left, .right⟩,
  ⟨1, .blank, .zero, .left, .right⟩,
  ⟨0, .zero, .one, .left, .right⟩,
  ⟨3, .zero, .blank, .stay, .left⟩,
  ⟨1, .zero, .zero, .stay, .stay⟩,
  ⟨4, .one, .one, .right, .right⟩,
  ⟨2, .zero, .blank, .left, .right⟩,
  ⟨5, .zero, .blank, .left, .stay⟩,
  ⟨0, .blank, .blank, .stay, .stay⟩,
  ⟨1, .one, .zero, .right, .left⟩,
  ⟨4, .zero, .blank, .stay, .left⟩,
  ⟨4, .one, .zero, .left, .left⟩,
  ⟨1, .zero, .blank, .stay, .stay⟩,
  ⟨4, .one, .zero, .left, .stay⟩,
  ⟨5, .zero, .blank, .right, .right⟩,
  ⟨0, .blank, .zero, .left, .right⟩,
  ⟨6, .one, .blank, .left, .right⟩,
  ⟨2, .one, .zero, .right, .right⟩,
  ⟨4, .zero, .blank, .left, .stay⟩,
  ⟨5, .blank, .blank, .stay, .right⟩,
  ⟨6, .blank, .blank, .right, .stay⟩,
  ⟨2, .blank, .zero, .left, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
