import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨6, .zero, .zero, .left, .left⟩,
  ⟨0, .blank, .one, .right, .right⟩,
  ⟨2, .blank, .blank, .right, .right⟩,
  ⟨1, .one, .blank, .left, .right⟩,
  ⟨1, .one, .one, .stay, .left⟩,
  ⟨6, .zero, .one, .right, .stay⟩,
  ⟨2, .blank, .one, .right, .right⟩,
  ⟨3, .blank, .blank, .left, .right⟩,
  ⟨1, .zero, .blank, .right, .left⟩,
  ⟨6, .zero, .one, .stay, .right⟩,
  ⟨1, .zero, .zero, .left, .left⟩,
  ⟨6, .one, .blank, .stay, .stay⟩,
  ⟨2, .zero, .blank, .right, .stay⟩,
  ⟨0, .one, .zero, .left, .left⟩,
  ⟨2, .zero, .zero, .right, .left⟩,
  ⟨3, .blank, .blank, .left, .left⟩,
  ⟨0, .zero, .zero, .stay, .stay⟩,
  ⟨5, .zero, .one, .left, .right⟩,
  ⟨5, .one, .one, .right, .stay⟩,
  ⟨1, .one, .zero, .right, .left⟩,
  ⟨0, .blank, .one, .stay, .right⟩,
  ⟨0, .blank, .blank, .stay, .right⟩,
  ⟨1, .blank, .zero, .left, .left⟩,
  ⟨4, .one, .one, .stay, .right⟩,
  ⟨4, .blank, .one, .stay, .left⟩,
  ⟨4, .blank, .zero, .stay, .left⟩,
  ⟨3, .zero, .zero, .left, .right⟩,
  ⟨4, .zero, .one, .left, .left⟩,
  ⟨0, .blank, .zero, .stay, .right⟩,
  ⟨0, .blank, .zero, .stay, .left⟩,
  ⟨2, .one, .zero, .stay, .right⟩,
  ⟨0, .zero, .zero, .stay, .right⟩,
  ⟨2, .one, .zero, .right, .left⟩,
  ⟨4, .zero, .zero, .stay, .left⟩,
  ⟨6, .one, .zero, .stay, .stay⟩,
  ⟨0, .blank, .blank, .left, .left⟩,
  ⟨2, .zero, .zero, .stay, .left⟩,
  ⟨5, .one, .zero, .right, .stay⟩,
  ⟨6, .blank, .one, .left, .stay⟩,
  ⟨2, .blank, .one, .stay, .right⟩,
  ⟨5, .zero, .zero, .right, .left⟩,
  ⟨4, .one, .blank, .stay, .left⟩,
  ⟨2, .blank, .blank, .right, .left⟩,
  ⟨3, .one, .one, .left, .left⟩,
  ⟨1, .blank, .blank, .left, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
