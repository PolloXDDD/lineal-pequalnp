import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨6, .blank, .one, .right, .right⟩,
  ⟨4, .zero, .blank, .left, .right⟩,
  ⟨4, .one, .blank, .left, .left⟩,
  ⟨0, .blank, .one, .stay, .left⟩,
  ⟨5, .zero, .blank, .stay, .stay⟩,
  ⟨4, .zero, .one, .left, .right⟩,
  ⟨2, .one, .blank, .left, .right⟩,
  ⟨3, .one, .zero, .left, .stay⟩,
  ⟨5, .blank, .zero, .stay, .left⟩,
  ⟨3, .zero, .zero, .right, .stay⟩,
  ⟨5, .one, .blank, .left, .right⟩,
  ⟨3, .one, .blank, .left, .left⟩,
  ⟨4, .one, .blank, .stay, .right⟩,
  ⟨0, .blank, .zero, .left, .left⟩,
  ⟨5, .one, .one, .stay, .stay⟩,
  ⟨6, .zero, .zero, .stay, .stay⟩,
  ⟨5, .blank, .blank, .right, .stay⟩,
  ⟨6, .zero, .zero, .left, .right⟩,
  ⟨6, .blank, .one, .right, .stay⟩,
  ⟨6, .blank, .zero, .stay, .stay⟩,
  ⟨4, .one, .blank, .stay, .stay⟩,
  ⟨6, .one, .one, .left, .left⟩,
  ⟨6, .blank, .one, .right, .stay⟩,
  ⟨1, .blank, .zero, .stay, .left⟩,
  ⟨5, .blank, .one, .left, .right⟩,
  ⟨2, .zero, .blank, .stay, .left⟩,
  ⟨0, .zero, .blank, .right, .right⟩,
  ⟨0, .zero, .one, .right, .right⟩,
  ⟨3, .zero, .zero, .stay, .stay⟩,
  ⟨4, .blank, .zero, .stay, .left⟩,
  ⟨0, .zero, .blank, .stay, .left⟩,
  ⟨5, .zero, .zero, .stay, .stay⟩,
  ⟨6, .zero, .one, .right, .left⟩,
  ⟨3, .blank, .blank, .right, .right⟩,
  ⟨2, .blank, .blank, .right, .right⟩,
  ⟨2, .one, .one, .stay, .left⟩,
  ⟨5, .one, .one, .right, .stay⟩,
  ⟨6, .blank, .one, .right, .stay⟩,
  ⟨1, .zero, .one, .stay, .right⟩,
  ⟨2, .blank, .one, .right, .left⟩,
  ⟨3, .zero, .zero, .right, .stay⟩,
  ⟨4, .blank, .one, .right, .right⟩,
  ⟨6, .blank, .zero, .stay, .stay⟩,
  ⟨1, .one, .one, .right, .stay⟩,
  ⟨4, .blank, .blank, .right, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
