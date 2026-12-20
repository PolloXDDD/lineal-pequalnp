import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨0, .zero, .zero, .left, .stay⟩,
  ⟨4, .one, .zero, .right, .stay⟩,
  ⟨1, .one, .one, .stay, .stay⟩,
  ⟨4, .one, .one, .right, .right⟩,
  ⟨6, .blank, .zero, .stay, .right⟩,
  ⟨3, .zero, .one, .stay, .right⟩,
  ⟨2, .blank, .zero, .stay, .left⟩,
  ⟨3, .blank, .blank, .stay, .right⟩,
  ⟨3, .blank, .blank, .stay, .right⟩,
  ⟨2, .zero, .one, .left, .right⟩,
  ⟨5, .blank, .one, .right, .left⟩,
  ⟨5, .one, .zero, .stay, .stay⟩,
  ⟨4, .blank, .zero, .stay, .stay⟩,
  ⟨0, .blank, .blank, .stay, .left⟩,
  ⟨1, .one, .blank, .stay, .left⟩,
  ⟨3, .zero, .zero, .left, .stay⟩,
  ⟨2, .blank, .blank, .left, .right⟩,
  ⟨6, .blank, .zero, .right, .stay⟩,
  ⟨0, .blank, .zero, .right, .right⟩,
  ⟨0, .zero, .one, .left, .left⟩,
  ⟨1, .zero, .zero, .stay, .right⟩,
  ⟨3, .one, .zero, .left, .right⟩,
  ⟨5, .one, .zero, .left, .left⟩,
  ⟨4, .blank, .one, .left, .left⟩,
  ⟨3, .one, .zero, .stay, .stay⟩,
  ⟨3, .zero, .zero, .stay, .stay⟩,
  ⟨4, .zero, .one, .right, .right⟩,
  ⟨3, .blank, .zero, .stay, .right⟩,
  ⟨0, .zero, .blank, .left, .right⟩,
  ⟨6, .one, .zero, .left, .stay⟩,
  ⟨0, .one, .blank, .right, .right⟩,
  ⟨2, .blank, .blank, .right, .right⟩,
  ⟨6, .zero, .blank, .left, .left⟩,
  ⟨2, .blank, .zero, .left, .left⟩,
  ⟨4, .zero, .blank, .right, .right⟩,
  ⟨1, .blank, .one, .left, .left⟩,
  ⟨6, .zero, .zero, .right, .right⟩,
  ⟨4, .zero, .one, .stay, .stay⟩,
  ⟨3, .zero, .zero, .right, .right⟩,
  ⟨2, .one, .zero, .left, .left⟩,
  ⟨1, .blank, .one, .left, .right⟩,
  ⟨4, .zero, .one, .left, .right⟩,
  ⟨0, .blank, .zero, .stay, .right⟩,
  ⟨0, .zero, .one, .stay, .left⟩,
  ⟨5, .blank, .zero, .left, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
