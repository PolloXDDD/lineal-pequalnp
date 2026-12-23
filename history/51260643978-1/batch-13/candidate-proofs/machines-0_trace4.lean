import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨0, .zero, .one, .right, .right⟩,
  ⟨1, .one, .one, .left, .left⟩,
  ⟨4, .zero, .zero, .stay, .left⟩,
  ⟨5, .one, .one, .stay, .right⟩,
  ⟨6, .zero, .blank, .left, .stay⟩,
  ⟨0, .zero, .zero, .right, .left⟩,
  ⟨0, .one, .one, .right, .right⟩,
  ⟨2, .zero, .blank, .right, .left⟩,
  ⟨0, .zero, .one, .left, .left⟩,
  ⟨6, .blank, .one, .stay, .stay⟩,
  ⟨2, .blank, .zero, .right, .left⟩,
  ⟨4, .blank, .zero, .stay, .right⟩,
  ⟨5, .zero, .zero, .left, .right⟩,
  ⟨4, .one, .zero, .right, .stay⟩,
  ⟨6, .zero, .one, .left, .stay⟩,
  ⟨5, .zero, .blank, .left, .right⟩,
  ⟨2, .blank, .zero, .left, .right⟩,
  ⟨5, .one, .one, .right, .stay⟩,
  ⟨5, .one, .zero, .stay, .right⟩,
  ⟨1, .one, .zero, .left, .left⟩,
  ⟨4, .blank, .one, .left, .right⟩,
  ⟨6, .one, .zero, .left, .left⟩,
  ⟨0, .blank, .blank, .right, .right⟩,
  ⟨1, .one, .zero, .left, .left⟩,
  ⟨2, .zero, .one, .left, .right⟩,
  ⟨1, .one, .one, .right, .left⟩,
  ⟨4, .blank, .blank, .right, .stay⟩,
  ⟨4, .zero, .zero, .stay, .right⟩,
  ⟨1, .one, .blank, .right, .right⟩,
  ⟨0, .zero, .zero, .right, .right⟩,
  ⟨1, .one, .blank, .right, .stay⟩,
  ⟨2, .one, .zero, .left, .left⟩,
  ⟨3, .one, .blank, .left, .stay⟩,
  ⟨6, .one, .one, .right, .right⟩,
  ⟨0, .zero, .blank, .right, .left⟩,
  ⟨3, .one, .blank, .right, .left⟩,
  ⟨0, .zero, .one, .right, .stay⟩,
  ⟨1, .zero, .blank, .stay, .left⟩,
  ⟨4, .zero, .blank, .right, .left⟩,
  ⟨3, .zero, .one, .right, .stay⟩,
  ⟨5, .blank, .one, .left, .stay⟩,
  ⟨5, .blank, .blank, .right, .stay⟩,
  ⟨0, .blank, .one, .right, .left⟩,
  ⟨3, .zero, .zero, .left, .right⟩,
  ⟨2, .zero, .one, .stay, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
