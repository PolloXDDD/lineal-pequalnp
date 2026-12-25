import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨5, .zero, .blank, .left, .right⟩,
  ⟨1, .zero, .one, .right, .stay⟩,
  ⟨0, .one, .one, .left, .left⟩,
  ⟨0, .blank, .one, .stay, .stay⟩,
  ⟨5, .blank, .zero, .left, .left⟩,
  ⟨5, .blank, .one, .left, .stay⟩,
  ⟨4, .one, .zero, .left, .left⟩,
  ⟨0, .one, .one, .stay, .stay⟩,
  ⟨4, .one, .blank, .stay, .stay⟩,
  ⟨6, .zero, .blank, .left, .right⟩,
  ⟨5, .one, .one, .right, .right⟩,
  ⟨0, .blank, .one, .stay, .right⟩,
  ⟨0, .one, .blank, .stay, .right⟩,
  ⟨4, .blank, .zero, .left, .right⟩,
  ⟨1, .zero, .one, .left, .left⟩,
  ⟨6, .one, .one, .stay, .stay⟩,
  ⟨0, .blank, .one, .stay, .stay⟩,
  ⟨5, .zero, .one, .stay, .stay⟩,
  ⟨5, .zero, .one, .left, .right⟩,
  ⟨3, .zero, .zero, .right, .left⟩,
  ⟨6, .one, .zero, .left, .right⟩,
  ⟨4, .blank, .zero, .stay, .right⟩,
  ⟨2, .zero, .blank, .right, .right⟩,
  ⟨3, .blank, .one, .right, .right⟩,
  ⟨1, .zero, .one, .stay, .right⟩,
  ⟨1, .blank, .one, .stay, .right⟩,
  ⟨2, .blank, .zero, .right, .left⟩,
  ⟨4, .one, .one, .left, .stay⟩,
  ⟨1, .blank, .one, .stay, .stay⟩,
  ⟨0, .one, .one, .stay, .right⟩,
  ⟨3, .blank, .blank, .right, .stay⟩,
  ⟨2, .blank, .blank, .left, .left⟩,
  ⟨3, .one, .zero, .left, .stay⟩,
  ⟨3, .zero, .zero, .right, .right⟩,
  ⟨6, .blank, .zero, .left, .stay⟩,
  ⟨1, .zero, .zero, .stay, .stay⟩,
  ⟨0, .one, .zero, .right, .right⟩,
  ⟨5, .blank, .zero, .left, .stay⟩,
  ⟨6, .zero, .one, .right, .left⟩,
  ⟨4, .blank, .zero, .left, .stay⟩,
  ⟨2, .one, .one, .right, .left⟩,
  ⟨4, .zero, .one, .left, .left⟩,
  ⟨0, .zero, .one, .left, .left⟩,
  ⟨3, .one, .one, .left, .stay⟩,
  ⟨5, .one, .blank, .left, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
