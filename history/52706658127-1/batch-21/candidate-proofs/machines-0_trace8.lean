import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨0, .zero, .blank, .left, .right⟩,
  ⟨1, .zero, .one, .right, .left⟩,
  ⟨4, .zero, .blank, .left, .stay⟩,
  ⟨5, .one, .one, .stay, .left⟩,
  ⟨4, .one, .zero, .stay, .stay⟩,
  ⟨0, .blank, .one, .stay, .left⟩,
  ⟨2, .blank, .one, .stay, .left⟩,
  ⟨1, .blank, .blank, .stay, .right⟩,
  ⟨0, .zero, .zero, .stay, .right⟩,
  ⟨4, .blank, .zero, .stay, .right⟩,
  ⟨3, .one, .blank, .left, .left⟩,
  ⟨3, .zero, .blank, .stay, .left⟩,
  ⟨6, .zero, .zero, .stay, .stay⟩,
  ⟨3, .one, .one, .right, .left⟩,
  ⟨3, .one, .one, .right, .right⟩,
  ⟨1, .one, .zero, .left, .right⟩,
  ⟨2, .zero, .one, .right, .stay⟩,
  ⟨3, .blank, .one, .stay, .left⟩,
  ⟨0, .one, .blank, .right, .right⟩,
  ⟨6, .one, .one, .right, .right⟩,
  ⟨1, .blank, .zero, .right, .stay⟩,
  ⟨2, .zero, .zero, .stay, .right⟩,
  ⟨3, .zero, .zero, .left, .left⟩,
  ⟨2, .zero, .blank, .stay, .right⟩,
  ⟨6, .zero, .blank, .left, .stay⟩,
  ⟨0, .blank, .zero, .stay, .stay⟩,
  ⟨2, .blank, .one, .stay, .stay⟩,
  ⟨4, .one, .zero, .left, .stay⟩,
  ⟨3, .one, .zero, .stay, .right⟩,
  ⟨5, .one, .blank, .stay, .right⟩,
  ⟨6, .zero, .zero, .right, .left⟩,
  ⟨5, .one, .zero, .left, .stay⟩,
  ⟨2, .one, .blank, .stay, .right⟩,
  ⟨6, .blank, .zero, .stay, .stay⟩,
  ⟨1, .one, .one, .right, .right⟩,
  ⟨5, .one, .one, .right, .right⟩,
  ⟨6, .one, .zero, .stay, .right⟩,
  ⟨0, .blank, .zero, .left, .left⟩,
  ⟨2, .blank, .one, .right, .right⟩,
  ⟨4, .one, .blank, .stay, .right⟩,
  ⟨4, .blank, .zero, .stay, .stay⟩,
  ⟨3, .blank, .zero, .stay, .stay⟩,
  ⟨6, .zero, .zero, .stay, .left⟩,
  ⟨6, .zero, .blank, .stay, .right⟩,
  ⟨1, .zero, .zero, .stay, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
