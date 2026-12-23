import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨5, .one, .blank, .left, .stay⟩,
  ⟨0, .blank, .one, .right, .left⟩,
  ⟨4, .blank, .zero, .left, .stay⟩,
  ⟨4, .one, .zero, .left, .stay⟩,
  ⟨2, .one, .blank, .left, .stay⟩,
  ⟨3, .one, .one, .left, .stay⟩,
  ⟨2, .one, .blank, .right, .stay⟩,
  ⟨2, .blank, .one, .left, .right⟩,
  ⟨4, .blank, .one, .right, .right⟩,
  ⟨5, .one, .one, .left, .stay⟩,
  ⟨2, .zero, .zero, .left, .left⟩,
  ⟨1, .zero, .one, .stay, .right⟩,
  ⟨6, .one, .one, .right, .right⟩,
  ⟨0, .blank, .one, .stay, .stay⟩,
  ⟨0, .blank, .one, .stay, .stay⟩,
  ⟨6, .one, .zero, .left, .right⟩,
  ⟨2, .blank, .blank, .left, .stay⟩,
  ⟨6, .one, .zero, .stay, .stay⟩,
  ⟨5, .zero, .zero, .right, .left⟩,
  ⟨6, .zero, .zero, .stay, .stay⟩,
  ⟨2, .blank, .blank, .stay, .left⟩,
  ⟨4, .blank, .blank, .left, .right⟩,
  ⟨5, .blank, .one, .right, .stay⟩,
  ⟨6, .one, .zero, .left, .right⟩,
  ⟨0, .zero, .blank, .right, .stay⟩,
  ⟨6, .zero, .blank, .stay, .left⟩,
  ⟨2, .blank, .zero, .left, .stay⟩,
  ⟨6, .one, .one, .left, .stay⟩,
  ⟨3, .one, .zero, .right, .right⟩,
  ⟨5, .one, .zero, .left, .right⟩,
  ⟨1, .zero, .one, .stay, .left⟩,
  ⟨3, .zero, .blank, .right, .right⟩,
  ⟨1, .blank, .zero, .stay, .left⟩,
  ⟨3, .zero, .zero, .right, .stay⟩,
  ⟨0, .blank, .zero, .left, .left⟩,
  ⟨4, .one, .zero, .stay, .right⟩,
  ⟨2, .blank, .one, .stay, .stay⟩,
  ⟨3, .blank, .zero, .left, .left⟩,
  ⟨5, .one, .zero, .stay, .stay⟩,
  ⟨1, .zero, .blank, .stay, .right⟩,
  ⟨5, .zero, .zero, .right, .right⟩,
  ⟨6, .zero, .one, .stay, .left⟩,
  ⟨6, .blank, .blank, .left, .stay⟩,
  ⟨0, .one, .zero, .right, .left⟩,
  ⟨3, .blank, .one, .left, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
