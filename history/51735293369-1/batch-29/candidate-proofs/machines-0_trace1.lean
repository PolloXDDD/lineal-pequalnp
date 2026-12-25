import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨4, .zero, .blank, .right, .right⟩,
  ⟨1, .one, .blank, .left, .right⟩,
  ⟨3, .blank, .zero, .stay, .right⟩,
  ⟨0, .one, .zero, .left, .left⟩,
  ⟨3, .one, .zero, .right, .left⟩,
  ⟨5, .zero, .blank, .right, .right⟩,
  ⟨3, .blank, .zero, .right, .right⟩,
  ⟨5, .blank, .blank, .right, .left⟩,
  ⟨5, .blank, .zero, .right, .right⟩,
  ⟨1, .blank, .blank, .right, .stay⟩,
  ⟨2, .one, .blank, .stay, .right⟩,
  ⟨4, .one, .zero, .stay, .right⟩,
  ⟨5, .zero, .blank, .stay, .stay⟩,
  ⟨3, .blank, .zero, .right, .right⟩,
  ⟨6, .blank, .blank, .right, .left⟩,
  ⟨2, .blank, .one, .stay, .stay⟩,
  ⟨0, .blank, .one, .right, .right⟩,
  ⟨0, .blank, .zero, .stay, .stay⟩,
  ⟨2, .zero, .blank, .stay, .left⟩,
  ⟨0, .zero, .blank, .left, .right⟩,
  ⟨3, .blank, .one, .left, .right⟩,
  ⟨2, .blank, .one, .right, .right⟩,
  ⟨2, .one, .blank, .right, .left⟩,
  ⟨0, .blank, .zero, .left, .left⟩,
  ⟨4, .blank, .zero, .right, .stay⟩,
  ⟨5, .zero, .zero, .right, .right⟩,
  ⟨4, .one, .blank, .right, .stay⟩,
  ⟨6, .one, .one, .left, .right⟩,
  ⟨4, .blank, .one, .left, .right⟩,
  ⟨4, .one, .blank, .right, .stay⟩,
  ⟨1, .blank, .zero, .left, .left⟩,
  ⟨4, .one, .one, .right, .left⟩,
  ⟨6, .blank, .one, .left, .left⟩,
  ⟨2, .one, .zero, .left, .right⟩,
  ⟨1, .blank, .zero, .stay, .stay⟩,
  ⟨4, .blank, .blank, .left, .stay⟩,
  ⟨4, .zero, .blank, .right, .right⟩,
  ⟨0, .zero, .zero, .left, .stay⟩,
  ⟨4, .zero, .zero, .right, .stay⟩,
  ⟨3, .blank, .blank, .stay, .right⟩,
  ⟨0, .one, .blank, .left, .right⟩,
  ⟨4, .blank, .one, .right, .right⟩,
  ⟨4, .one, .one, .left, .right⟩,
  ⟨0, .zero, .blank, .right, .stay⟩,
  ⟨1, .zero, .one, .stay, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
