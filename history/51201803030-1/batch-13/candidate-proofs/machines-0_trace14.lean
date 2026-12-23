import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨0, .blank, .zero, .left, .left⟩,
  ⟨5, .blank, .zero, .left, .right⟩,
  ⟨6, .zero, .blank, .stay, .right⟩,
  ⟨4, .blank, .blank, .left, .stay⟩,
  ⟨3, .blank, .blank, .stay, .left⟩,
  ⟨6, .one, .zero, .right, .right⟩,
  ⟨5, .zero, .one, .left, .stay⟩,
  ⟨4, .one, .one, .right, .stay⟩,
  ⟨6, .zero, .one, .left, .stay⟩,
  ⟨5, .blank, .one, .left, .left⟩,
  ⟨1, .zero, .blank, .stay, .stay⟩,
  ⟨4, .one, .blank, .right, .right⟩,
  ⟨3, .zero, .blank, .stay, .right⟩,
  ⟨4, .blank, .blank, .left, .right⟩,
  ⟨3, .zero, .zero, .stay, .stay⟩,
  ⟨6, .zero, .zero, .left, .left⟩,
  ⟨4, .blank, .blank, .right, .left⟩,
  ⟨3, .blank, .one, .right, .right⟩,
  ⟨0, .zero, .zero, .right, .left⟩,
  ⟨0, .blank, .blank, .stay, .stay⟩,
  ⟨6, .blank, .blank, .left, .left⟩,
  ⟨4, .one, .one, .left, .right⟩,
  ⟨5, .blank, .one, .left, .right⟩,
  ⟨3, .blank, .one, .stay, .stay⟩,
  ⟨6, .zero, .one, .left, .left⟩,
  ⟨4, .zero, .zero, .right, .left⟩,
  ⟨1, .one, .one, .right, .right⟩,
  ⟨0, .zero, .zero, .right, .stay⟩,
  ⟨4, .blank, .blank, .left, .stay⟩,
  ⟨0, .one, .blank, .stay, .stay⟩,
  ⟨2, .zero, .one, .right, .right⟩,
  ⟨5, .zero, .zero, .right, .stay⟩,
  ⟨0, .one, .one, .right, .right⟩,
  ⟨0, .blank, .one, .left, .right⟩,
  ⟨2, .blank, .one, .left, .left⟩,
  ⟨3, .blank, .one, .right, .left⟩,
  ⟨5, .one, .one, .left, .stay⟩,
  ⟨4, .one, .one, .left, .stay⟩,
  ⟨1, .zero, .one, .left, .right⟩,
  ⟨5, .blank, .one, .stay, .left⟩,
  ⟨4, .blank, .zero, .stay, .left⟩,
  ⟨4, .one, .one, .right, .right⟩,
  ⟨6, .one, .one, .right, .right⟩,
  ⟨0, .one, .blank, .left, .left⟩,
  ⟨0, .blank, .blank, .right, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
