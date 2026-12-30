import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨5, .zero, .zero, .left, .left⟩,
  ⟨4, .zero, .blank, .left, .stay⟩,
  ⟨2, .blank, .one, .right, .stay⟩,
  ⟨6, .zero, .blank, .stay, .left⟩,
  ⟨4, .one, .one, .left, .left⟩,
  ⟨6, .one, .one, .right, .stay⟩,
  ⟨2, .zero, .one, .stay, .right⟩,
  ⟨1, .zero, .blank, .left, .right⟩,
  ⟨0, .zero, .blank, .left, .right⟩,
  ⟨3, .one, .one, .stay, .left⟩,
  ⟨3, .one, .blank, .stay, .stay⟩,
  ⟨5, .one, .one, .stay, .right⟩,
  ⟨3, .one, .zero, .stay, .right⟩,
  ⟨0, .blank, .one, .stay, .left⟩,
  ⟨4, .blank, .zero, .left, .left⟩,
  ⟨1, .zero, .blank, .left, .right⟩,
  ⟨6, .one, .one, .right, .stay⟩,
  ⟨5, .zero, .one, .right, .left⟩,
  ⟨3, .blank, .one, .stay, .left⟩,
  ⟨5, .blank, .zero, .left, .right⟩,
  ⟨5, .blank, .blank, .left, .right⟩,
  ⟨2, .zero, .one, .right, .left⟩,
  ⟨3, .zero, .one, .stay, .left⟩,
  ⟨0, .blank, .zero, .left, .stay⟩,
  ⟨4, .blank, .one, .right, .left⟩,
  ⟨3, .one, .blank, .right, .stay⟩,
  ⟨4, .one, .one, .left, .left⟩,
  ⟨5, .zero, .one, .right, .stay⟩,
  ⟨5, .zero, .blank, .right, .stay⟩,
  ⟨4, .zero, .blank, .right, .right⟩,
  ⟨5, .zero, .one, .left, .stay⟩,
  ⟨6, .blank, .zero, .right, .left⟩,
  ⟨6, .blank, .zero, .left, .stay⟩,
  ⟨0, .blank, .blank, .right, .right⟩,
  ⟨6, .blank, .zero, .left, .stay⟩,
  ⟨3, .zero, .zero, .right, .right⟩,
  ⟨3, .zero, .blank, .stay, .stay⟩,
  ⟨4, .blank, .one, .left, .right⟩,
  ⟨5, .one, .blank, .left, .left⟩,
  ⟨6, .one, .blank, .stay, .stay⟩,
  ⟨3, .one, .one, .right, .stay⟩,
  ⟨1, .one, .one, .stay, .stay⟩,
  ⟨4, .zero, .zero, .stay, .stay⟩,
  ⟨6, .blank, .blank, .stay, .right⟩,
  ⟨6, .one, .zero, .right, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
