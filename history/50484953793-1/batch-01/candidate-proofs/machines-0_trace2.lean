import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨2, .blank, .blank, .left, .left⟩,
  ⟨0, .blank, .one, .right, .stay⟩,
  ⟨4, .blank, .one, .stay, .stay⟩,
  ⟨1, .blank, .blank, .right, .right⟩,
  ⟨5, .blank, .zero, .right, .left⟩,
  ⟨3, .one, .blank, .left, .left⟩,
  ⟨6, .one, .blank, .right, .stay⟩,
  ⟨4, .blank, .one, .stay, .stay⟩,
  ⟨3, .one, .blank, .right, .stay⟩,
  ⟨0, .one, .zero, .left, .right⟩,
  ⟨2, .blank, .blank, .right, .right⟩,
  ⟨3, .zero, .zero, .stay, .stay⟩,
  ⟨0, .blank, .one, .stay, .right⟩,
  ⟨4, .one, .one, .right, .stay⟩,
  ⟨2, .zero, .zero, .left, .stay⟩,
  ⟨1, .one, .one, .left, .left⟩,
  ⟨6, .zero, .one, .stay, .left⟩,
  ⟨0, .one, .one, .right, .left⟩,
  ⟨5, .zero, .blank, .left, .right⟩,
  ⟨4, .blank, .blank, .right, .left⟩,
  ⟨6, .zero, .blank, .left, .right⟩,
  ⟨4, .zero, .zero, .stay, .right⟩,
  ⟨5, .zero, .blank, .stay, .stay⟩,
  ⟨4, .one, .blank, .left, .right⟩,
  ⟨6, .zero, .one, .stay, .stay⟩,
  ⟨4, .zero, .one, .left, .stay⟩,
  ⟨0, .one, .one, .stay, .left⟩,
  ⟨5, .blank, .blank, .left, .right⟩,
  ⟨4, .one, .zero, .stay, .left⟩,
  ⟨5, .zero, .blank, .right, .left⟩,
  ⟨5, .zero, .one, .right, .stay⟩,
  ⟨1, .zero, .zero, .right, .left⟩,
  ⟨1, .one, .one, .left, .stay⟩,
  ⟨0, .blank, .zero, .stay, .stay⟩,
  ⟨3, .blank, .blank, .stay, .left⟩,
  ⟨4, .blank, .zero, .right, .right⟩,
  ⟨4, .one, .one, .stay, .left⟩,
  ⟨1, .zero, .zero, .stay, .left⟩,
  ⟨0, .blank, .one, .stay, .right⟩,
  ⟨3, .blank, .blank, .left, .right⟩,
  ⟨1, .one, .one, .left, .right⟩,
  ⟨3, .one, .blank, .stay, .stay⟩,
  ⟨0, .one, .one, .right, .left⟩,
  ⟨0, .blank, .zero, .left, .right⟩,
  ⟨1, .blank, .one, .right, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
