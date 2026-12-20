import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨1, .one, .zero, .left, .right⟩,
  ⟨5, .one, .blank, .left, .right⟩,
  ⟨1, .blank, .zero, .right, .stay⟩,
  ⟨0, .one, .blank, .right, .stay⟩,
  ⟨6, .zero, .zero, .stay, .left⟩,
  ⟨4, .blank, .one, .right, .left⟩,
  ⟨6, .blank, .blank, .right, .left⟩,
  ⟨1, .blank, .blank, .stay, .stay⟩,
  ⟨6, .one, .zero, .stay, .right⟩,
  ⟨0, .blank, .zero, .right, .left⟩,
  ⟨0, .one, .one, .left, .left⟩,
  ⟨0, .zero, .blank, .left, .stay⟩,
  ⟨3, .blank, .blank, .right, .left⟩,
  ⟨4, .blank, .one, .right, .left⟩,
  ⟨6, .one, .blank, .stay, .stay⟩,
  ⟨5, .blank, .zero, .right, .right⟩,
  ⟨1, .zero, .zero, .right, .stay⟩,
  ⟨5, .one, .zero, .left, .stay⟩,
  ⟨2, .zero, .blank, .stay, .left⟩,
  ⟨1, .zero, .zero, .left, .stay⟩,
  ⟨4, .blank, .one, .left, .left⟩,
  ⟨5, .zero, .zero, .right, .right⟩,
  ⟨4, .blank, .zero, .right, .left⟩,
  ⟨4, .one, .blank, .left, .right⟩,
  ⟨3, .blank, .one, .left, .stay⟩,
  ⟨5, .zero, .zero, .right, .right⟩,
  ⟨5, .blank, .blank, .stay, .right⟩,
  ⟨2, .one, .blank, .right, .stay⟩,
  ⟨3, .blank, .one, .stay, .right⟩,
  ⟨3, .blank, .zero, .left, .stay⟩,
  ⟨0, .one, .blank, .left, .left⟩,
  ⟨4, .one, .blank, .stay, .right⟩,
  ⟨3, .zero, .one, .stay, .stay⟩,
  ⟨5, .blank, .one, .stay, .left⟩,
  ⟨3, .blank, .one, .right, .right⟩,
  ⟨1, .zero, .blank, .right, .stay⟩,
  ⟨5, .zero, .one, .right, .left⟩,
  ⟨1, .one, .blank, .stay, .left⟩,
  ⟨4, .blank, .zero, .left, .right⟩,
  ⟨0, .one, .zero, .left, .stay⟩,
  ⟨5, .one, .one, .stay, .left⟩,
  ⟨5, .one, .one, .right, .stay⟩,
  ⟨0, .one, .one, .right, .stay⟩,
  ⟨0, .zero, .blank, .stay, .stay⟩,
  ⟨5, .zero, .blank, .stay, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
