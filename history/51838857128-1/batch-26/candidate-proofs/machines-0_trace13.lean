import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨4, .blank, .zero, .left, .right⟩,
  ⟨2, .blank, .blank, .left, .left⟩,
  ⟨5, .one, .one, .stay, .left⟩,
  ⟨3, .blank, .one, .right, .left⟩,
  ⟨0, .blank, .one, .right, .left⟩,
  ⟨6, .zero, .one, .stay, .right⟩,
  ⟨2, .blank, .one, .stay, .stay⟩,
  ⟨0, .zero, .zero, .stay, .right⟩,
  ⟨3, .one, .one, .left, .left⟩,
  ⟨3, .one, .blank, .stay, .left⟩,
  ⟨5, .one, .blank, .right, .left⟩,
  ⟨2, .zero, .one, .stay, .right⟩,
  ⟨3, .blank, .blank, .stay, .left⟩,
  ⟨4, .zero, .one, .left, .stay⟩,
  ⟨4, .blank, .one, .right, .left⟩,
  ⟨4, .zero, .zero, .stay, .stay⟩,
  ⟨0, .zero, .blank, .stay, .right⟩,
  ⟨0, .one, .blank, .left, .stay⟩,
  ⟨0, .blank, .one, .left, .right⟩,
  ⟨0, .blank, .one, .left, .left⟩,
  ⟨5, .blank, .zero, .right, .stay⟩,
  ⟨5, .one, .blank, .stay, .stay⟩,
  ⟨0, .blank, .blank, .right, .stay⟩,
  ⟨5, .zero, .one, .stay, .stay⟩,
  ⟨3, .zero, .one, .left, .left⟩,
  ⟨6, .zero, .one, .stay, .right⟩,
  ⟨3, .one, .zero, .left, .stay⟩,
  ⟨3, .one, .blank, .right, .stay⟩,
  ⟨0, .blank, .blank, .right, .right⟩,
  ⟨5, .one, .zero, .left, .stay⟩,
  ⟨4, .one, .one, .stay, .right⟩,
  ⟨1, .zero, .blank, .right, .left⟩,
  ⟨4, .blank, .blank, .left, .left⟩,
  ⟨2, .zero, .blank, .left, .right⟩,
  ⟨3, .blank, .blank, .stay, .stay⟩,
  ⟨3, .zero, .blank, .left, .left⟩,
  ⟨6, .blank, .blank, .right, .stay⟩,
  ⟨3, .blank, .zero, .left, .right⟩,
  ⟨6, .zero, .zero, .left, .stay⟩,
  ⟨2, .one, .one, .left, .left⟩,
  ⟨5, .blank, .zero, .right, .right⟩,
  ⟨4, .blank, .one, .left, .stay⟩,
  ⟨5, .one, .one, .right, .right⟩,
  ⟨6, .blank, .blank, .right, .left⟩,
  ⟨6, .zero, .one, .left, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
