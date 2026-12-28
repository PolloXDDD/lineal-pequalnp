import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨4, .one, .blank, .stay, .left⟩,
  ⟨1, .one, .blank, .left, .stay⟩,
  ⟨1, .zero, .blank, .stay, .stay⟩,
  ⟨1, .blank, .blank, .stay, .right⟩,
  ⟨5, .blank, .blank, .right, .stay⟩,
  ⟨0, .zero, .zero, .stay, .right⟩,
  ⟨4, .blank, .zero, .stay, .left⟩,
  ⟨3, .zero, .zero, .left, .stay⟩,
  ⟨0, .blank, .one, .left, .stay⟩,
  ⟨6, .blank, .zero, .right, .left⟩,
  ⟨3, .one, .zero, .stay, .stay⟩,
  ⟨6, .blank, .zero, .right, .stay⟩,
  ⟨4, .one, .zero, .stay, .left⟩,
  ⟨2, .blank, .one, .right, .stay⟩,
  ⟨4, .zero, .blank, .right, .left⟩,
  ⟨0, .one, .blank, .right, .left⟩,
  ⟨6, .blank, .one, .stay, .stay⟩,
  ⟨0, .one, .one, .stay, .right⟩,
  ⟨2, .one, .zero, .right, .left⟩,
  ⟨3, .zero, .zero, .left, .stay⟩,
  ⟨3, .one, .blank, .right, .right⟩,
  ⟨2, .one, .one, .stay, .right⟩,
  ⟨5, .zero, .blank, .right, .left⟩,
  ⟨3, .blank, .zero, .stay, .stay⟩,
  ⟨5, .blank, .one, .stay, .right⟩,
  ⟨2, .blank, .one, .left, .right⟩,
  ⟨4, .one, .blank, .left, .left⟩,
  ⟨5, .blank, .blank, .left, .stay⟩,
  ⟨5, .zero, .zero, .right, .left⟩,
  ⟨1, .blank, .blank, .right, .stay⟩,
  ⟨4, .zero, .zero, .right, .stay⟩,
  ⟨5, .one, .blank, .stay, .left⟩,
  ⟨4, .one, .one, .left, .stay⟩,
  ⟨0, .zero, .one, .stay, .right⟩,
  ⟨4, .zero, .blank, .left, .right⟩,
  ⟨1, .zero, .one, .left, .left⟩,
  ⟨6, .blank, .zero, .right, .left⟩,
  ⟨6, .zero, .zero, .left, .stay⟩,
  ⟨3, .one, .zero, .right, .right⟩,
  ⟨6, .one, .blank, .left, .left⟩,
  ⟨1, .one, .zero, .stay, .right⟩,
  ⟨3, .blank, .zero, .left, .right⟩,
  ⟨0, .blank, .zero, .right, .left⟩,
  ⟨0, .zero, .blank, .right, .right⟩,
  ⟨0, .blank, .blank, .stay, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
