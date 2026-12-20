import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨1, .blank, .one, .left, .right⟩,
  ⟨3, .one, .blank, .right, .right⟩,
  ⟨0, .blank, .zero, .right, .left⟩,
  ⟨2, .one, .one, .left, .left⟩,
  ⟨0, .one, .zero, .right, .right⟩,
  ⟨6, .blank, .one, .stay, .right⟩,
  ⟨0, .blank, .zero, .left, .left⟩,
  ⟨1, .one, .one, .left, .right⟩,
  ⟨3, .zero, .zero, .left, .right⟩,
  ⟨1, .zero, .blank, .right, .left⟩,
  ⟨1, .zero, .blank, .stay, .right⟩,
  ⟨6, .zero, .zero, .right, .left⟩,
  ⟨3, .blank, .zero, .left, .stay⟩,
  ⟨4, .one, .one, .stay, .right⟩,
  ⟨3, .zero, .zero, .right, .stay⟩,
  ⟨1, .one, .blank, .left, .left⟩,
  ⟨6, .blank, .zero, .stay, .left⟩,
  ⟨1, .zero, .zero, .right, .left⟩,
  ⟨5, .zero, .blank, .stay, .right⟩,
  ⟨3, .zero, .blank, .stay, .left⟩,
  ⟨2, .blank, .blank, .left, .right⟩,
  ⟨4, .zero, .one, .stay, .left⟩,
  ⟨4, .blank, .one, .right, .stay⟩,
  ⟨4, .blank, .blank, .left, .left⟩,
  ⟨5, .blank, .zero, .stay, .stay⟩,
  ⟨2, .blank, .one, .left, .stay⟩,
  ⟨4, .blank, .one, .left, .stay⟩,
  ⟨0, .one, .blank, .left, .right⟩,
  ⟨6, .one, .one, .left, .left⟩,
  ⟨6, .zero, .one, .right, .right⟩,
  ⟨5, .zero, .zero, .stay, .right⟩,
  ⟨5, .zero, .one, .stay, .left⟩,
  ⟨3, .one, .one, .stay, .left⟩,
  ⟨2, .one, .zero, .left, .right⟩,
  ⟨4, .zero, .blank, .right, .right⟩,
  ⟨0, .zero, .zero, .right, .left⟩,
  ⟨0, .zero, .zero, .stay, .stay⟩,
  ⟨4, .zero, .blank, .right, .stay⟩,
  ⟨1, .zero, .zero, .left, .right⟩,
  ⟨5, .zero, .blank, .left, .right⟩,
  ⟨2, .blank, .one, .right, .right⟩,
  ⟨4, .zero, .blank, .left, .right⟩,
  ⟨4, .one, .zero, .left, .stay⟩,
  ⟨0, .zero, .blank, .left, .right⟩,
  ⟨0, .one, .blank, .left, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
