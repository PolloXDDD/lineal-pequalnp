import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨3, .blank, .one, .left, .stay⟩,
  ⟨0, .blank, .zero, .stay, .stay⟩,
  ⟨3, .zero, .zero, .left, .right⟩,
  ⟨0, .zero, .one, .stay, .left⟩,
  ⟨6, .zero, .one, .stay, .right⟩,
  ⟨0, .zero, .blank, .right, .stay⟩,
  ⟨3, .blank, .blank, .right, .right⟩,
  ⟨1, .one, .zero, .left, .left⟩,
  ⟨4, .blank, .one, .stay, .right⟩,
  ⟨4, .one, .one, .right, .right⟩,
  ⟨6, .zero, .blank, .left, .stay⟩,
  ⟨1, .blank, .one, .stay, .right⟩,
  ⟨2, .zero, .zero, .left, .right⟩,
  ⟨2, .blank, .zero, .right, .stay⟩,
  ⟨4, .zero, .blank, .right, .right⟩,
  ⟨1, .blank, .one, .right, .right⟩,
  ⟨6, .blank, .zero, .right, .left⟩,
  ⟨1, .blank, .one, .left, .left⟩,
  ⟨4, .blank, .blank, .right, .right⟩,
  ⟨2, .blank, .one, .stay, .right⟩,
  ⟨5, .zero, .blank, .right, .left⟩,
  ⟨5, .zero, .blank, .stay, .left⟩,
  ⟨0, .zero, .one, .stay, .stay⟩,
  ⟨4, .one, .blank, .right, .left⟩,
  ⟨4, .one, .zero, .left, .stay⟩,
  ⟨2, .zero, .zero, .stay, .stay⟩,
  ⟨6, .blank, .zero, .left, .stay⟩,
  ⟨4, .blank, .blank, .left, .stay⟩,
  ⟨5, .zero, .zero, .right, .right⟩,
  ⟨5, .zero, .zero, .right, .stay⟩,
  ⟨3, .zero, .blank, .stay, .left⟩,
  ⟨3, .one, .zero, .right, .right⟩,
  ⟨1, .blank, .zero, .stay, .stay⟩,
  ⟨1, .one, .one, .right, .right⟩,
  ⟨0, .blank, .one, .left, .left⟩,
  ⟨0, .one, .zero, .left, .right⟩,
  ⟨0, .blank, .zero, .right, .left⟩,
  ⟨4, .blank, .blank, .left, .stay⟩,
  ⟨5, .blank, .one, .right, .stay⟩,
  ⟨3, .blank, .one, .stay, .stay⟩,
  ⟨1, .blank, .zero, .stay, .left⟩,
  ⟨3, .one, .zero, .right, .stay⟩,
  ⟨6, .zero, .zero, .stay, .stay⟩,
  ⟨6, .zero, .one, .right, .stay⟩,
  ⟨1, .blank, .blank, .stay, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
