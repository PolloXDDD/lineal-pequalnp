import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨1, .blank, .blank, .stay, .left⟩,
  ⟨0, .blank, .one, .right, .stay⟩,
  ⟨4, .blank, .zero, .right, .right⟩,
  ⟨4, .zero, .blank, .stay, .right⟩,
  ⟨0, .zero, .blank, .stay, .right⟩,
  ⟨4, .zero, .one, .left, .left⟩,
  ⟨4, .zero, .one, .stay, .right⟩,
  ⟨1, .zero, .one, .right, .right⟩,
  ⟨5, .zero, .blank, .left, .stay⟩,
  ⟨6, .one, .one, .left, .stay⟩,
  ⟨5, .one, .zero, .right, .right⟩,
  ⟨4, .zero, .zero, .stay, .stay⟩,
  ⟨1, .blank, .zero, .left, .right⟩,
  ⟨1, .one, .zero, .stay, .stay⟩,
  ⟨1, .one, .one, .stay, .left⟩,
  ⟨2, .blank, .blank, .left, .left⟩,
  ⟨2, .one, .zero, .left, .left⟩,
  ⟨6, .zero, .one, .right, .left⟩,
  ⟨1, .zero, .blank, .right, .left⟩,
  ⟨0, .blank, .blank, .stay, .left⟩,
  ⟨2, .one, .one, .left, .right⟩,
  ⟨5, .blank, .zero, .left, .left⟩,
  ⟨3, .blank, .one, .left, .stay⟩,
  ⟨3, .zero, .zero, .right, .right⟩,
  ⟨4, .one, .blank, .stay, .left⟩,
  ⟨2, .blank, .zero, .right, .left⟩,
  ⟨4, .zero, .blank, .right, .right⟩,
  ⟨3, .zero, .blank, .left, .right⟩,
  ⟨6, .blank, .zero, .stay, .right⟩,
  ⟨0, .blank, .zero, .stay, .left⟩,
  ⟨1, .one, .blank, .stay, .left⟩,
  ⟨5, .one, .one, .right, .left⟩,
  ⟨0, .zero, .one, .stay, .stay⟩,
  ⟨6, .zero, .zero, .left, .right⟩,
  ⟨2, .zero, .blank, .right, .right⟩,
  ⟨5, .one, .blank, .left, .left⟩,
  ⟨1, .zero, .one, .right, .right⟩,
  ⟨0, .one, .zero, .stay, .left⟩,
  ⟨5, .zero, .zero, .left, .right⟩,
  ⟨2, .zero, .blank, .right, .right⟩,
  ⟨3, .zero, .blank, .left, .stay⟩,
  ⟨3, .blank, .zero, .left, .right⟩,
  ⟨0, .blank, .zero, .stay, .right⟩,
  ⟨2, .blank, .blank, .right, .left⟩,
  ⟨5, .blank, .zero, .left, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
