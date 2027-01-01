import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨4, .blank, .zero, .stay, .left⟩,
  ⟨1, .zero, .blank, .stay, .right⟩,
  ⟨3, .zero, .one, .stay, .right⟩,
  ⟨6, .one, .blank, .stay, .stay⟩,
  ⟨4, .one, .zero, .stay, .stay⟩,
  ⟨2, .blank, .one, .stay, .stay⟩,
  ⟨4, .zero, .blank, .left, .left⟩,
  ⟨4, .one, .zero, .right, .left⟩,
  ⟨2, .zero, .one, .right, .stay⟩,
  ⟨6, .zero, .blank, .stay, .left⟩,
  ⟨6, .blank, .one, .right, .right⟩,
  ⟨3, .zero, .zero, .right, .stay⟩,
  ⟨6, .blank, .blank, .right, .right⟩,
  ⟨5, .blank, .one, .left, .right⟩,
  ⟨5, .one, .blank, .left, .right⟩,
  ⟨5, .blank, .one, .stay, .stay⟩,
  ⟨2, .blank, .one, .stay, .right⟩,
  ⟨0, .one, .zero, .stay, .left⟩,
  ⟨4, .zero, .blank, .stay, .right⟩,
  ⟨1, .zero, .one, .left, .left⟩,
  ⟨6, .blank, .zero, .right, .stay⟩,
  ⟨5, .blank, .zero, .right, .right⟩,
  ⟨5, .one, .blank, .right, .right⟩,
  ⟨0, .zero, .one, .left, .stay⟩,
  ⟨6, .zero, .one, .right, .right⟩,
  ⟨0, .blank, .zero, .right, .left⟩,
  ⟨5, .zero, .blank, .left, .stay⟩,
  ⟨0, .one, .blank, .right, .left⟩,
  ⟨2, .one, .zero, .left, .stay⟩,
  ⟨6, .blank, .zero, .right, .right⟩,
  ⟨5, .zero, .blank, .right, .right⟩,
  ⟨4, .one, .one, .right, .stay⟩,
  ⟨4, .zero, .zero, .right, .left⟩,
  ⟨6, .one, .blank, .stay, .left⟩,
  ⟨3, .blank, .zero, .left, .left⟩,
  ⟨6, .one, .blank, .stay, .stay⟩,
  ⟨4, .one, .zero, .left, .right⟩,
  ⟨6, .zero, .blank, .right, .right⟩,
  ⟨4, .blank, .blank, .right, .stay⟩,
  ⟨3, .zero, .blank, .stay, .stay⟩,
  ⟨0, .one, .one, .right, .left⟩,
  ⟨3, .blank, .zero, .stay, .left⟩,
  ⟨3, .one, .zero, .right, .left⟩,
  ⟨1, .blank, .one, .left, .stay⟩,
  ⟨0, .zero, .zero, .stay, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
