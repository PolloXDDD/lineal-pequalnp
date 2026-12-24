import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨1, .zero, .blank, .right, .right⟩,
  ⟨4, .zero, .one, .left, .left⟩,
  ⟨5, .one, .zero, .right, .right⟩,
  ⟨0, .one, .zero, .stay, .left⟩,
  ⟨5, .blank, .one, .left, .right⟩,
  ⟨4, .one, .blank, .right, .right⟩,
  ⟨2, .zero, .blank, .right, .right⟩,
  ⟨1, .blank, .zero, .stay, .stay⟩,
  ⟨5, .blank, .one, .left, .stay⟩,
  ⟨5, .blank, .one, .right, .left⟩,
  ⟨2, .zero, .zero, .right, .stay⟩,
  ⟨1, .blank, .blank, .left, .stay⟩,
  ⟨4, .zero, .one, .stay, .left⟩,
  ⟨0, .one, .blank, .left, .stay⟩,
  ⟨4, .one, .zero, .right, .left⟩,
  ⟨3, .zero, .blank, .stay, .left⟩,
  ⟨4, .blank, .one, .right, .right⟩,
  ⟨3, .one, .blank, .left, .left⟩,
  ⟨5, .one, .one, .right, .left⟩,
  ⟨1, .zero, .blank, .right, .stay⟩,
  ⟨5, .one, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .right, .left⟩,
  ⟨0, .blank, .one, .stay, .left⟩,
  ⟨4, .blank, .blank, .stay, .right⟩,
  ⟨5, .one, .one, .stay, .stay⟩,
  ⟨6, .blank, .zero, .left, .stay⟩,
  ⟨3, .blank, .one, .stay, .right⟩,
  ⟨4, .blank, .one, .left, .right⟩,
  ⟨0, .one, .blank, .right, .stay⟩,
  ⟨3, .blank, .zero, .right, .left⟩,
  ⟨2, .zero, .zero, .stay, .left⟩,
  ⟨5, .blank, .one, .left, .stay⟩,
  ⟨3, .blank, .blank, .left, .left⟩,
  ⟨0, .zero, .blank, .right, .right⟩,
  ⟨3, .blank, .one, .left, .stay⟩,
  ⟨5, .blank, .one, .left, .stay⟩,
  ⟨1, .zero, .blank, .left, .stay⟩,
  ⟨4, .blank, .zero, .right, .right⟩,
  ⟨1, .blank, .one, .right, .stay⟩,
  ⟨2, .zero, .zero, .stay, .left⟩,
  ⟨4, .zero, .zero, .left, .right⟩,
  ⟨5, .blank, .blank, .right, .stay⟩,
  ⟨1, .blank, .zero, .stay, .right⟩,
  ⟨0, .blank, .zero, .left, .left⟩,
  ⟨1, .zero, .blank, .left, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
