import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨5, .zero, .zero, .right, .stay⟩,
  ⟨4, .one, .one, .stay, .right⟩,
  ⟨6, .blank, .zero, .stay, .right⟩,
  ⟨1, .blank, .one, .left, .left⟩,
  ⟨2, .zero, .zero, .stay, .left⟩,
  ⟨2, .one, .blank, .left, .left⟩,
  ⟨1, .zero, .zero, .stay, .stay⟩,
  ⟨4, .zero, .blank, .stay, .left⟩,
  ⟨3, .blank, .blank, .left, .stay⟩,
  ⟨6, .one, .blank, .right, .stay⟩,
  ⟨6, .blank, .blank, .stay, .stay⟩,
  ⟨2, .blank, .zero, .left, .right⟩,
  ⟨0, .one, .one, .left, .right⟩,
  ⟨5, .blank, .one, .left, .right⟩,
  ⟨4, .zero, .zero, .stay, .right⟩,
  ⟨6, .one, .blank, .left, .right⟩,
  ⟨3, .zero, .blank, .stay, .right⟩,
  ⟨6, .one, .blank, .left, .right⟩,
  ⟨4, .one, .one, .right, .right⟩,
  ⟨3, .zero, .blank, .right, .right⟩,
  ⟨3, .blank, .zero, .right, .stay⟩,
  ⟨0, .one, .blank, .right, .right⟩,
  ⟨3, .blank, .blank, .right, .right⟩,
  ⟨4, .blank, .zero, .left, .stay⟩,
  ⟨5, .one, .blank, .right, .right⟩,
  ⟨4, .zero, .blank, .stay, .right⟩,
  ⟨0, .one, .blank, .stay, .stay⟩,
  ⟨4, .one, .blank, .stay, .stay⟩,
  ⟨6, .one, .one, .right, .stay⟩,
  ⟨6, .blank, .one, .left, .stay⟩,
  ⟨3, .one, .one, .left, .right⟩,
  ⟨3, .zero, .one, .left, .left⟩,
  ⟨4, .one, .one, .left, .stay⟩,
  ⟨1, .zero, .blank, .left, .stay⟩,
  ⟨2, .blank, .blank, .stay, .right⟩,
  ⟨0, .zero, .one, .stay, .stay⟩,
  ⟨1, .zero, .blank, .stay, .right⟩,
  ⟨4, .blank, .zero, .right, .left⟩,
  ⟨6, .blank, .zero, .stay, .right⟩,
  ⟨1, .blank, .blank, .stay, .right⟩,
  ⟨0, .blank, .one, .left, .stay⟩,
  ⟨4, .zero, .one, .stay, .right⟩,
  ⟨0, .zero, .zero, .stay, .stay⟩,
  ⟨5, .zero, .blank, .left, .right⟩,
  ⟨5, .zero, .one, .right, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
