import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨0, .zero, .one, .stay, .left⟩,
  ⟨3, .zero, .zero, .left, .stay⟩,
  ⟨0, .zero, .one, .stay, .left⟩,
  ⟨3, .one, .zero, .stay, .stay⟩,
  ⟨6, .one, .one, .right, .left⟩,
  ⟨2, .zero, .zero, .left, .left⟩,
  ⟨0, .blank, .one, .right, .stay⟩,
  ⟨3, .zero, .one, .right, .right⟩,
  ⟨6, .zero, .blank, .stay, .right⟩,
  ⟨4, .zero, .one, .right, .left⟩,
  ⟨5, .blank, .zero, .stay, .left⟩,
  ⟨0, .zero, .one, .stay, .right⟩,
  ⟨5, .one, .zero, .stay, .stay⟩,
  ⟨4, .one, .blank, .right, .left⟩,
  ⟨4, .one, .blank, .stay, .stay⟩,
  ⟨0, .blank, .blank, .left, .stay⟩,
  ⟨4, .one, .zero, .stay, .left⟩,
  ⟨4, .blank, .blank, .right, .right⟩,
  ⟨3, .one, .blank, .left, .right⟩,
  ⟨0, .zero, .zero, .right, .stay⟩,
  ⟨5, .one, .zero, .stay, .stay⟩,
  ⟨6, .blank, .blank, .stay, .right⟩,
  ⟨6, .one, .zero, .stay, .right⟩,
  ⟨4, .one, .one, .stay, .left⟩,
  ⟨6, .one, .one, .stay, .right⟩,
  ⟨0, .blank, .one, .right, .right⟩,
  ⟨1, .zero, .blank, .right, .right⟩,
  ⟨6, .one, .zero, .left, .right⟩,
  ⟨2, .zero, .one, .left, .right⟩,
  ⟨2, .zero, .blank, .stay, .left⟩,
  ⟨4, .zero, .blank, .right, .right⟩,
  ⟨5, .one, .one, .right, .stay⟩,
  ⟨4, .blank, .blank, .stay, .stay⟩,
  ⟨4, .blank, .blank, .left, .stay⟩,
  ⟨3, .one, .zero, .stay, .right⟩,
  ⟨5, .zero, .blank, .stay, .right⟩,
  ⟨3, .blank, .zero, .stay, .right⟩,
  ⟨4, .zero, .zero, .left, .right⟩,
  ⟨4, .blank, .zero, .right, .stay⟩,
  ⟨6, .blank, .blank, .stay, .left⟩,
  ⟨2, .blank, .blank, .left, .left⟩,
  ⟨3, .one, .one, .left, .stay⟩,
  ⟨5, .zero, .zero, .stay, .stay⟩,
  ⟨0, .blank, .blank, .stay, .right⟩,
  ⟨1, .zero, .blank, .right, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
