import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨0, .blank, .one, .stay, .left⟩,
  ⟨0, .zero, .one, .left, .stay⟩,
  ⟨4, .zero, .one, .stay, .left⟩,
  ⟨2, .one, .one, .right, .right⟩,
  ⟨4, .zero, .blank, .stay, .stay⟩,
  ⟨0, .blank, .blank, .stay, .left⟩,
  ⟨3, .zero, .zero, .left, .left⟩,
  ⟨1, .one, .one, .right, .right⟩,
  ⟨4, .blank, .one, .stay, .stay⟩,
  ⟨4, .blank, .one, .left, .stay⟩,
  ⟨3, .zero, .zero, .right, .right⟩,
  ⟨5, .one, .zero, .left, .left⟩,
  ⟨4, .one, .blank, .right, .right⟩,
  ⟨0, .one, .one, .stay, .right⟩,
  ⟨0, .one, .zero, .left, .stay⟩,
  ⟨1, .one, .blank, .left, .left⟩,
  ⟨4, .zero, .zero, .right, .right⟩,
  ⟨3, .blank, .blank, .right, .right⟩,
  ⟨2, .one, .one, .right, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨3, .one, .blank, .right, .right⟩,
  ⟨3, .one, .blank, .right, .stay⟩,
  ⟨5, .blank, .zero, .left, .stay⟩,
  ⟨1, .zero, .one, .right, .left⟩,
  ⟨4, .one, .zero, .stay, .right⟩,
  ⟨0, .one, .blank, .right, .stay⟩,
  ⟨6, .blank, .zero, .right, .stay⟩,
  ⟨4, .blank, .blank, .right, .right⟩,
  ⟨2, .zero, .blank, .left, .right⟩,
  ⟨6, .zero, .one, .stay, .left⟩,
  ⟨2, .blank, .blank, .left, .left⟩,
  ⟨3, .blank, .zero, .left, .right⟩,
  ⟨0, .one, .zero, .stay, .left⟩,
  ⟨0, .zero, .one, .right, .stay⟩,
  ⟨5, .one, .one, .left, .left⟩,
  ⟨3, .one, .blank, .right, .left⟩,
  ⟨4, .blank, .zero, .stay, .right⟩,
  ⟨3, .zero, .one, .left, .stay⟩,
  ⟨0, .zero, .zero, .right, .right⟩,
  ⟨2, .blank, .zero, .stay, .stay⟩,
  ⟨0, .zero, .one, .right, .right⟩,
  ⟨0, .blank, .one, .left, .stay⟩,
  ⟨1, .blank, .one, .right, .left⟩,
  ⟨2, .one, .blank, .right, .left⟩,
  ⟨5, .one, .zero, .left, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
