import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨6, .one, .zero, .right, .stay⟩,
  ⟨3, .zero, .zero, .left, .stay⟩,
  ⟨2, .one, .blank, .stay, .left⟩,
  ⟨4, .one, .one, .stay, .left⟩,
  ⟨5, .zero, .zero, .left, .right⟩,
  ⟨5, .one, .one, .right, .left⟩,
  ⟨2, .zero, .zero, .stay, .right⟩,
  ⟨4, .blank, .zero, .left, .right⟩,
  ⟨4, .one, .one, .right, .stay⟩,
  ⟨1, .blank, .zero, .left, .right⟩,
  ⟨4, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .stay, .stay⟩,
  ⟨1, .zero, .one, .right, .right⟩,
  ⟨2, .blank, .blank, .left, .left⟩,
  ⟨5, .blank, .blank, .right, .right⟩,
  ⟨5, .one, .zero, .right, .left⟩,
  ⟨6, .blank, .zero, .right, .left⟩,
  ⟨4, .zero, .one, .stay, .left⟩,
  ⟨1, .one, .one, .right, .right⟩,
  ⟨5, .blank, .blank, .left, .right⟩,
  ⟨3, .blank, .one, .right, .left⟩,
  ⟨1, .one, .one, .right, .right⟩,
  ⟨3, .one, .zero, .right, .right⟩,
  ⟨0, .blank, .one, .stay, .left⟩,
  ⟨1, .blank, .zero, .stay, .right⟩,
  ⟨2, .one, .zero, .stay, .left⟩,
  ⟨2, .zero, .one, .right, .left⟩,
  ⟨5, .zero, .zero, .stay, .stay⟩,
  ⟨6, .blank, .blank, .left, .left⟩,
  ⟨2, .one, .one, .right, .right⟩,
  ⟨4, .one, .blank, .left, .right⟩,
  ⟨5, .blank, .zero, .right, .right⟩,
  ⟨4, .one, .zero, .stay, .left⟩,
  ⟨6, .zero, .one, .right, .right⟩,
  ⟨3, .one, .one, .stay, .right⟩,
  ⟨1, .one, .zero, .stay, .stay⟩,
  ⟨6, .one, .one, .left, .left⟩,
  ⟨3, .blank, .blank, .stay, .right⟩,
  ⟨3, .zero, .zero, .stay, .right⟩,
  ⟨4, .zero, .zero, .left, .right⟩,
  ⟨5, .blank, .blank, .right, .left⟩,
  ⟨4, .one, .zero, .stay, .stay⟩,
  ⟨1, .zero, .blank, .stay, .stay⟩,
  ⟨4, .zero, .zero, .right, .left⟩,
  ⟨3, .blank, .zero, .right, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
