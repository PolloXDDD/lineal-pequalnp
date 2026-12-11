import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨6, .zero, .one, .stay, .right⟩,
  ⟨4, .one, .one, .left, .right⟩,
  ⟨0, .zero, .zero, .stay, .stay⟩,
  ⟨0, .one, .blank, .left, .right⟩,
  ⟨6, .blank, .blank, .right, .right⟩,
  ⟨3, .blank, .blank, .left, .stay⟩,
  ⟨6, .zero, .one, .left, .stay⟩,
  ⟨4, .one, .one, .right, .right⟩,
  ⟨4, .zero, .zero, .right, .right⟩,
  ⟨3, .zero, .zero, .left, .stay⟩,
  ⟨6, .one, .one, .right, .right⟩,
  ⟨0, .zero, .zero, .stay, .stay⟩,
  ⟨6, .blank, .one, .right, .stay⟩,
  ⟨3, .blank, .blank, .left, .stay⟩,
  ⟨6, .blank, .blank, .left, .stay⟩,
  ⟨1, .one, .blank, .stay, .stay⟩,
  ⟨3, .one, .zero, .stay, .stay⟩,
  ⟨4, .blank, .blank, .stay, .stay⟩,
  ⟨0, .zero, .one, .stay, .right⟩,
  ⟨3, .blank, .blank, .stay, .stay⟩,
  ⟨4, .zero, .one, .right, .left⟩,
  ⟨6, .zero, .zero, .right, .right⟩,
  ⟨3, .zero, .zero, .stay, .left⟩,
  ⟨6, .one, .one, .right, .left⟩,
  ⟨4, .zero, .zero, .left, .stay⟩,
  ⟨4, .blank, .blank, .left, .left⟩,
  ⟨5, .zero, .one, .left, .right⟩,
  ⟨4, .blank, .zero, .left, .stay⟩,
  ⟨6, .one, .zero, .right, .left⟩,
  ⟨2, .one, .blank, .left, .right⟩,
  ⟨2, .blank, .blank, .stay, .right⟩,
  ⟨0, .one, .blank, .stay, .right⟩,
  ⟨5, .zero, .blank, .stay, .left⟩,
  ⟨0, .zero, .zero, .stay, .right⟩,
  ⟨3, .one, .zero, .left, .right⟩,
  ⟨5, .one, .one, .stay, .left⟩,
  ⟨4, .one, .one, .left, .stay⟩,
  ⟨2, .one, .blank, .left, .right⟩,
  ⟨0, .blank, .zero, .right, .stay⟩,
  ⟨3, .zero, .one, .right, .right⟩,
  ⟨5, .blank, .zero, .left, .left⟩,
  ⟨6, .zero, .one, .stay, .stay⟩,
  ⟨2, .zero, .blank, .right, .right⟩,
  ⟨4, .one, .one, .stay, .stay⟩,
  ⟨2, .blank, .blank, .right, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
