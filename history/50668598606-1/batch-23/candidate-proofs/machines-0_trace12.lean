import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨5, .blank, .zero, .left, .stay⟩,
  ⟨4, .zero, .one, .stay, .right⟩,
  ⟨6, .zero, .zero, .stay, .right⟩,
  ⟨5, .one, .one, .stay, .right⟩,
  ⟨4, .zero, .zero, .left, .left⟩,
  ⟨3, .blank, .one, .right, .left⟩,
  ⟨0, .zero, .blank, .stay, .stay⟩,
  ⟨5, .blank, .blank, .left, .stay⟩,
  ⟨1, .blank, .blank, .left, .left⟩,
  ⟨3, .blank, .blank, .right, .left⟩,
  ⟨0, .one, .zero, .stay, .left⟩,
  ⟨3, .zero, .zero, .left, .right⟩,
  ⟨5, .one, .zero, .right, .right⟩,
  ⟨5, .blank, .blank, .stay, .left⟩,
  ⟨3, .zero, .one, .right, .left⟩,
  ⟨6, .one, .one, .right, .left⟩,
  ⟨5, .one, .blank, .stay, .right⟩,
  ⟨5, .one, .zero, .right, .stay⟩,
  ⟨4, .one, .one, .right, .right⟩,
  ⟨4, .zero, .one, .stay, .stay⟩,
  ⟨3, .zero, .one, .right, .right⟩,
  ⟨6, .one, .one, .stay, .left⟩,
  ⟨0, .one, .blank, .stay, .right⟩,
  ⟨2, .one, .one, .stay, .right⟩,
  ⟨5, .blank, .blank, .left, .left⟩,
  ⟨2, .blank, .blank, .right, .right⟩,
  ⟨1, .one, .blank, .right, .stay⟩,
  ⟨1, .zero, .zero, .stay, .left⟩,
  ⟨2, .one, .one, .left, .left⟩,
  ⟨4, .zero, .blank, .stay, .right⟩,
  ⟨3, .blank, .one, .left, .right⟩,
  ⟨4, .zero, .zero, .left, .right⟩,
  ⟨4, .zero, .one, .left, .stay⟩,
  ⟨3, .one, .zero, .right, .stay⟩,
  ⟨5, .one, .blank, .right, .stay⟩,
  ⟨3, .blank, .zero, .left, .stay⟩,
  ⟨5, .blank, .one, .left, .stay⟩,
  ⟨3, .blank, .one, .left, .right⟩,
  ⟨6, .one, .zero, .stay, .stay⟩,
  ⟨6, .zero, .one, .right, .stay⟩,
  ⟨6, .one, .zero, .right, .right⟩,
  ⟨1, .one, .zero, .right, .right⟩,
  ⟨2, .zero, .zero, .left, .stay⟩,
  ⟨4, .blank, .blank, .right, .left⟩,
  ⟨5, .one, .blank, .left, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
