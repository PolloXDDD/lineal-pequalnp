import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨5, .one, .one, .left, .left⟩,
  ⟨4, .one, .one, .stay, .stay⟩,
  ⟨2, .zero, .blank, .right, .right⟩,
  ⟨1, .blank, .zero, .right, .left⟩,
  ⟨0, .blank, .zero, .left, .stay⟩,
  ⟨3, .zero, .zero, .left, .stay⟩,
  ⟨0, .zero, .one, .left, .stay⟩,
  ⟨6, .one, .one, .left, .stay⟩,
  ⟨0, .zero, .blank, .left, .right⟩,
  ⟨4, .one, .blank, .left, .right⟩,
  ⟨4, .one, .one, .left, .stay⟩,
  ⟨4, .zero, .one, .left, .stay⟩,
  ⟨1, .blank, .one, .right, .right⟩,
  ⟨3, .one, .zero, .left, .right⟩,
  ⟨3, .zero, .zero, .right, .right⟩,
  ⟨0, .zero, .blank, .right, .stay⟩,
  ⟨2, .zero, .blank, .left, .stay⟩,
  ⟨3, .zero, .one, .left, .stay⟩,
  ⟨2, .blank, .one, .left, .left⟩,
  ⟨2, .blank, .blank, .stay, .left⟩,
  ⟨0, .one, .blank, .right, .right⟩,
  ⟨2, .blank, .one, .left, .left⟩,
  ⟨1, .one, .blank, .right, .right⟩,
  ⟨5, .one, .one, .left, .right⟩,
  ⟨5, .blank, .blank, .stay, .right⟩,
  ⟨0, .zero, .one, .left, .left⟩,
  ⟨0, .zero, .one, .stay, .left⟩,
  ⟨4, .zero, .zero, .right, .stay⟩,
  ⟨0, .one, .blank, .stay, .left⟩,
  ⟨0, .zero, .one, .left, .stay⟩,
  ⟨1, .blank, .one, .left, .right⟩,
  ⟨4, .zero, .one, .left, .left⟩,
  ⟨1, .blank, .zero, .right, .right⟩,
  ⟨5, .one, .one, .left, .stay⟩,
  ⟨0, .blank, .blank, .right, .left⟩,
  ⟨0, .zero, .one, .left, .left⟩,
  ⟨5, .one, .zero, .right, .right⟩,
  ⟨5, .blank, .zero, .stay, .stay⟩,
  ⟨4, .one, .blank, .right, .right⟩,
  ⟨1, .blank, .blank, .right, .left⟩,
  ⟨6, .blank, .zero, .stay, .right⟩,
  ⟨6, .zero, .one, .stay, .right⟩,
  ⟨5, .zero, .blank, .right, .stay⟩,
  ⟨0, .zero, .blank, .right, .left⟩,
  ⟨3, .zero, .blank, .left, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
