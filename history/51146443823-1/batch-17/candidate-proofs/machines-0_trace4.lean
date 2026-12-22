import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨4, .zero, .blank, .left, .stay⟩,
  ⟨3, .one, .zero, .right, .right⟩,
  ⟨4, .one, .one, .left, .stay⟩,
  ⟨6, .one, .one, .left, .left⟩,
  ⟨6, .zero, .zero, .stay, .left⟩,
  ⟨0, .one, .one, .right, .right⟩,
  ⟨1, .zero, .blank, .stay, .right⟩,
  ⟨0, .zero, .blank, .stay, .stay⟩,
  ⟨5, .one, .one, .stay, .stay⟩,
  ⟨0, .zero, .zero, .right, .right⟩,
  ⟨3, .one, .blank, .right, .stay⟩,
  ⟨6, .blank, .zero, .left, .right⟩,
  ⟨2, .zero, .one, .stay, .left⟩,
  ⟨1, .blank, .one, .right, .left⟩,
  ⟨5, .blank, .zero, .stay, .right⟩,
  ⟨0, .one, .blank, .stay, .stay⟩,
  ⟨4, .zero, .one, .right, .right⟩,
  ⟨4, .blank, .one, .stay, .right⟩,
  ⟨4, .blank, .one, .left, .stay⟩,
  ⟨3, .one, .one, .right, .right⟩,
  ⟨4, .blank, .one, .right, .right⟩,
  ⟨2, .one, .zero, .left, .stay⟩,
  ⟨0, .blank, .blank, .left, .right⟩,
  ⟨6, .blank, .blank, .left, .right⟩,
  ⟨3, .blank, .one, .stay, .stay⟩,
  ⟨1, .zero, .one, .left, .right⟩,
  ⟨6, .one, .one, .left, .right⟩,
  ⟨6, .blank, .zero, .stay, .right⟩,
  ⟨2, .one, .blank, .stay, .right⟩,
  ⟨4, .one, .zero, .left, .stay⟩,
  ⟨6, .one, .zero, .stay, .right⟩,
  ⟨2, .blank, .one, .left, .left⟩,
  ⟨4, .blank, .blank, .stay, .left⟩,
  ⟨4, .blank, .zero, .stay, .left⟩,
  ⟨0, .zero, .one, .left, .left⟩,
  ⟨1, .zero, .blank, .stay, .stay⟩,
  ⟨0, .one, .one, .right, .stay⟩,
  ⟨2, .zero, .one, .left, .stay⟩,
  ⟨3, .one, .one, .left, .stay⟩,
  ⟨5, .one, .blank, .right, .right⟩,
  ⟨0, .blank, .zero, .stay, .right⟩,
  ⟨6, .one, .blank, .right, .stay⟩,
  ⟨6, .zero, .one, .right, .right⟩,
  ⟨2, .blank, .blank, .right, .stay⟩,
  ⟨3, .zero, .blank, .right, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
