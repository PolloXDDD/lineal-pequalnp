import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨3, .zero, .blank, .left, .right⟩,
  ⟨3, .blank, .blank, .right, .stay⟩,
  ⟨6, .blank, .blank, .right, .right⟩,
  ⟨4, .one, .zero, .left, .left⟩,
  ⟨4, .blank, .blank, .left, .right⟩,
  ⟨6, .one, .zero, .left, .left⟩,
  ⟨4, .zero, .zero, .stay, .right⟩,
  ⟨1, .blank, .zero, .stay, .stay⟩,
  ⟨5, .one, .zero, .stay, .stay⟩,
  ⟨3, .one, .blank, .left, .left⟩,
  ⟨1, .blank, .one, .right, .right⟩,
  ⟨0, .one, .blank, .right, .right⟩,
  ⟨1, .one, .blank, .right, .left⟩,
  ⟨5, .zero, .one, .right, .right⟩,
  ⟨0, .blank, .blank, .right, .left⟩,
  ⟨3, .blank, .one, .right, .right⟩,
  ⟨6, .zero, .zero, .right, .stay⟩,
  ⟨3, .one, .zero, .left, .stay⟩,
  ⟨1, .blank, .blank, .right, .left⟩,
  ⟨0, .one, .one, .stay, .stay⟩,
  ⟨3, .one, .zero, .right, .left⟩,
  ⟨1, .zero, .blank, .left, .right⟩,
  ⟨6, .one, .one, .left, .stay⟩,
  ⟨1, .one, .zero, .stay, .stay⟩,
  ⟨4, .blank, .blank, .right, .right⟩,
  ⟨4, .blank, .zero, .left, .right⟩,
  ⟨0, .one, .one, .right, .stay⟩,
  ⟨5, .blank, .zero, .right, .stay⟩,
  ⟨4, .zero, .blank, .right, .stay⟩,
  ⟨0, .blank, .one, .left, .stay⟩,
  ⟨6, .one, .blank, .stay, .left⟩,
  ⟨4, .zero, .zero, .left, .right⟩,
  ⟨4, .zero, .one, .left, .stay⟩,
  ⟨1, .blank, .blank, .right, .right⟩,
  ⟨1, .zero, .one, .right, .left⟩,
  ⟨4, .blank, .zero, .stay, .stay⟩,
  ⟨4, .one, .one, .stay, .stay⟩,
  ⟨2, .one, .blank, .right, .left⟩,
  ⟨5, .zero, .blank, .left, .stay⟩,
  ⟨5, .blank, .blank, .right, .right⟩,
  ⟨1, .blank, .blank, .right, .left⟩,
  ⟨2, .one, .zero, .right, .stay⟩,
  ⟨0, .zero, .blank, .right, .left⟩,
  ⟨4, .zero, .blank, .right, .stay⟩,
  ⟨0, .one, .blank, .right, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
