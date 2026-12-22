import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨1, .zero, .blank, .stay, .stay⟩,
  ⟨6, .zero, .blank, .left, .right⟩,
  ⟨0, .blank, .zero, .stay, .left⟩,
  ⟨3, .zero, .blank, .left, .right⟩,
  ⟨5, .one, .blank, .right, .right⟩,
  ⟨0, .one, .zero, .stay, .stay⟩,
  ⟨2, .blank, .blank, .right, .right⟩,
  ⟨0, .zero, .blank, .stay, .left⟩,
  ⟨5, .zero, .one, .right, .stay⟩,
  ⟨5, .blank, .blank, .right, .left⟩,
  ⟨5, .blank, .zero, .right, .right⟩,
  ⟨3, .zero, .one, .stay, .left⟩,
  ⟨4, .zero, .blank, .stay, .stay⟩,
  ⟨5, .blank, .blank, .left, .right⟩,
  ⟨5, .one, .one, .right, .stay⟩,
  ⟨0, .blank, .one, .left, .left⟩,
  ⟨3, .zero, .zero, .right, .stay⟩,
  ⟨0, .blank, .one, .left, .stay⟩,
  ⟨3, .one, .zero, .stay, .left⟩,
  ⟨1, .blank, .one, .right, .stay⟩,
  ⟨5, .blank, .one, .right, .left⟩,
  ⟨3, .blank, .zero, .stay, .right⟩,
  ⟨4, .one, .one, .left, .right⟩,
  ⟨3, .one, .zero, .left, .left⟩,
  ⟨4, .one, .one, .stay, .right⟩,
  ⟨3, .one, .zero, .stay, .right⟩,
  ⟨0, .one, .zero, .right, .right⟩,
  ⟨1, .one, .blank, .left, .left⟩,
  ⟨3, .one, .blank, .stay, .stay⟩,
  ⟨3, .zero, .zero, .stay, .left⟩,
  ⟨1, .one, .zero, .left, .right⟩,
  ⟨2, .zero, .one, .left, .stay⟩,
  ⟨4, .zero, .blank, .right, .right⟩,
  ⟨2, .one, .blank, .left, .right⟩,
  ⟨0, .zero, .blank, .right, .right⟩,
  ⟨0, .blank, .one, .left, .stay⟩,
  ⟨4, .one, .one, .stay, .stay⟩,
  ⟨0, .one, .one, .left, .right⟩,
  ⟨2, .one, .blank, .stay, .stay⟩,
  ⟨4, .blank, .blank, .left, .right⟩,
  ⟨2, .blank, .one, .right, .right⟩,
  ⟨4, .blank, .zero, .right, .stay⟩,
  ⟨2, .one, .blank, .right, .left⟩,
  ⟨5, .blank, .zero, .stay, .left⟩,
  ⟨2, .blank, .zero, .right, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
