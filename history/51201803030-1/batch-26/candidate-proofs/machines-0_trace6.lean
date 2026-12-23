import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨3, .one, .one, .stay, .left⟩,
  ⟨1, .zero, .zero, .left, .stay⟩,
  ⟨4, .zero, .blank, .left, .right⟩,
  ⟨4, .blank, .one, .left, .right⟩,
  ⟨3, .blank, .zero, .stay, .right⟩,
  ⟨6, .one, .zero, .left, .stay⟩,
  ⟨4, .blank, .blank, .right, .left⟩,
  ⟨6, .blank, .blank, .right, .stay⟩,
  ⟨3, .zero, .zero, .left, .right⟩,
  ⟨5, .blank, .blank, .stay, .stay⟩,
  ⟨1, .zero, .zero, .left, .left⟩,
  ⟨3, .one, .one, .left, .right⟩,
  ⟨2, .blank, .one, .left, .right⟩,
  ⟨6, .zero, .one, .right, .right⟩,
  ⟨6, .blank, .one, .right, .stay⟩,
  ⟨6, .blank, .blank, .stay, .right⟩,
  ⟨4, .blank, .zero, .right, .left⟩,
  ⟨5, .blank, .blank, .left, .right⟩,
  ⟨6, .zero, .blank, .right, .left⟩,
  ⟨6, .one, .zero, .right, .right⟩,
  ⟨5, .zero, .zero, .stay, .stay⟩,
  ⟨6, .blank, .one, .left, .stay⟩,
  ⟨2, .blank, .zero, .left, .right⟩,
  ⟨2, .zero, .zero, .right, .right⟩,
  ⟨0, .blank, .zero, .right, .stay⟩,
  ⟨4, .one, .blank, .left, .right⟩,
  ⟨2, .blank, .blank, .left, .left⟩,
  ⟨1, .one, .blank, .right, .left⟩,
  ⟨2, .blank, .blank, .stay, .right⟩,
  ⟨6, .blank, .one, .right, .stay⟩,
  ⟨4, .one, .one, .stay, .left⟩,
  ⟨4, .blank, .zero, .right, .stay⟩,
  ⟨2, .zero, .zero, .stay, .left⟩,
  ⟨3, .blank, .blank, .left, .stay⟩,
  ⟨3, .one, .zero, .right, .stay⟩,
  ⟨0, .one, .one, .left, .right⟩,
  ⟨4, .one, .blank, .left, .right⟩,
  ⟨3, .zero, .blank, .left, .right⟩,
  ⟨2, .zero, .blank, .stay, .stay⟩,
  ⟨1, .one, .zero, .right, .right⟩,
  ⟨0, .zero, .one, .stay, .stay⟩,
  ⟨5, .blank, .one, .right, .right⟩,
  ⟨6, .one, .one, .left, .stay⟩,
  ⟨2, .zero, .blank, .left, .right⟩,
  ⟨3, .blank, .one, .left, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
