import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨1, .zero, .blank, .left, .right⟩,
  ⟨4, .zero, .blank, .left, .left⟩,
  ⟨5, .zero, .blank, .right, .left⟩,
  ⟨0, .zero, .one, .stay, .stay⟩,
  ⟨3, .blank, .zero, .right, .stay⟩,
  ⟨5, .blank, .zero, .right, .stay⟩,
  ⟨0, .one, .zero, .right, .stay⟩,
  ⟨3, .blank, .blank, .stay, .left⟩,
  ⟨3, .blank, .one, .stay, .left⟩,
  ⟨1, .blank, .zero, .right, .left⟩,
  ⟨1, .blank, .blank, .stay, .right⟩,
  ⟨1, .zero, .zero, .left, .left⟩,
  ⟨1, .zero, .zero, .right, .left⟩,
  ⟨2, .one, .zero, .left, .left⟩,
  ⟨5, .zero, .one, .right, .left⟩,
  ⟨2, .zero, .zero, .left, .left⟩,
  ⟨0, .blank, .blank, .stay, .left⟩,
  ⟨4, .zero, .blank, .stay, .left⟩,
  ⟨5, .blank, .zero, .left, .stay⟩,
  ⟨3, .zero, .one, .left, .right⟩,
  ⟨2, .blank, .blank, .stay, .right⟩,
  ⟨4, .one, .zero, .stay, .stay⟩,
  ⟨4, .blank, .blank, .stay, .stay⟩,
  ⟨3, .blank, .zero, .right, .left⟩,
  ⟨1, .blank, .zero, .left, .left⟩,
  ⟨4, .zero, .zero, .left, .stay⟩,
  ⟨2, .blank, .zero, .right, .right⟩,
  ⟨1, .one, .zero, .left, .left⟩,
  ⟨2, .blank, .zero, .left, .left⟩,
  ⟨6, .zero, .one, .left, .right⟩,
  ⟨5, .zero, .one, .right, .left⟩,
  ⟨3, .blank, .one, .stay, .right⟩,
  ⟨4, .zero, .one, .right, .right⟩,
  ⟨5, .zero, .zero, .stay, .stay⟩,
  ⟨3, .zero, .zero, .right, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨5, .one, .zero, .stay, .stay⟩,
  ⟨0, .blank, .zero, .left, .right⟩,
  ⟨5, .blank, .blank, .right, .left⟩,
  ⟨3, .one, .one, .right, .right⟩,
  ⟨5, .blank, .zero, .left, .stay⟩,
  ⟨4, .one, .blank, .left, .right⟩,
  ⟨1, .one, .zero, .left, .stay⟩,
  ⟨4, .blank, .one, .left, .right⟩,
  ⟨0, .zero, .zero, .stay, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
