import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨2, .blank, .blank, .right, .stay⟩,
  ⟨4, .blank, .one, .left, .right⟩,
  ⟨6, .blank, .one, .stay, .stay⟩,
  ⟨0, .blank, .blank, .stay, .right⟩,
  ⟨3, .blank, .zero, .left, .left⟩,
  ⟨6, .blank, .one, .stay, .left⟩,
  ⟨4, .zero, .one, .right, .left⟩,
  ⟨2, .zero, .one, .left, .right⟩,
  ⟨2, .one, .zero, .right, .stay⟩,
  ⟨5, .one, .one, .stay, .left⟩,
  ⟨4, .blank, .zero, .left, .stay⟩,
  ⟨5, .zero, .one, .stay, .left⟩,
  ⟨2, .blank, .zero, .left, .left⟩,
  ⟨0, .one, .zero, .stay, .right⟩,
  ⟨2, .blank, .blank, .stay, .stay⟩,
  ⟨3, .zero, .zero, .right, .right⟩,
  ⟨6, .blank, .one, .stay, .right⟩,
  ⟨2, .one, .zero, .stay, .right⟩,
  ⟨1, .blank, .blank, .left, .stay⟩,
  ⟨6, .one, .blank, .stay, .left⟩,
  ⟨4, .zero, .one, .stay, .stay⟩,
  ⟨6, .blank, .zero, .left, .right⟩,
  ⟨1, .one, .zero, .left, .left⟩,
  ⟨4, .zero, .blank, .stay, .right⟩,
  ⟨6, .blank, .blank, .stay, .right⟩,
  ⟨1, .blank, .blank, .left, .left⟩,
  ⟨2, .zero, .blank, .left, .right⟩,
  ⟨2, .blank, .one, .right, .right⟩,
  ⟨5, .blank, .blank, .stay, .right⟩,
  ⟨0, .blank, .one, .left, .left⟩,
  ⟨3, .one, .one, .left, .stay⟩,
  ⟨1, .one, .one, .left, .left⟩,
  ⟨5, .blank, .zero, .left, .left⟩,
  ⟨5, .zero, .blank, .right, .stay⟩,
  ⟨6, .zero, .one, .right, .right⟩,
  ⟨3, .one, .blank, .stay, .right⟩,
  ⟨2, .zero, .zero, .stay, .stay⟩,
  ⟨6, .zero, .zero, .left, .right⟩,
  ⟨1, .blank, .blank, .left, .stay⟩,
  ⟨2, .one, .one, .right, .right⟩,
  ⟨3, .blank, .one, .right, .left⟩,
  ⟨1, .one, .one, .stay, .stay⟩,
  ⟨2, .zero, .zero, .stay, .left⟩,
  ⟨0, .blank, .blank, .left, .left⟩,
  ⟨2, .zero, .blank, .left, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
