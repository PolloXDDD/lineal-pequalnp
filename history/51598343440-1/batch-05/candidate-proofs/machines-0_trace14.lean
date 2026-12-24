import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨2, .blank, .zero, .left, .right⟩,
  ⟨1, .blank, .zero, .left, .right⟩,
  ⟨4, .blank, .blank, .stay, .left⟩,
  ⟨2, .one, .blank, .right, .stay⟩,
  ⟨6, .blank, .blank, .stay, .right⟩,
  ⟨4, .zero, .blank, .stay, .stay⟩,
  ⟨0, .blank, .zero, .stay, .stay⟩,
  ⟨1, .zero, .zero, .stay, .right⟩,
  ⟨1, .blank, .one, .left, .right⟩,
  ⟨3, .one, .zero, .left, .right⟩,
  ⟨2, .zero, .one, .left, .right⟩,
  ⟨4, .blank, .blank, .right, .left⟩,
  ⟨0, .blank, .zero, .right, .right⟩,
  ⟨0, .blank, .blank, .left, .left⟩,
  ⟨0, .one, .one, .right, .left⟩,
  ⟨3, .one, .blank, .right, .right⟩,
  ⟨1, .blank, .zero, .left, .right⟩,
  ⟨0, .blank, .zero, .stay, .right⟩,
  ⟨2, .blank, .one, .left, .right⟩,
  ⟨5, .zero, .blank, .left, .stay⟩,
  ⟨6, .one, .one, .left, .right⟩,
  ⟨2, .one, .blank, .stay, .right⟩,
  ⟨4, .one, .zero, .right, .stay⟩,
  ⟨4, .zero, .zero, .left, .right⟩,
  ⟨1, .one, .one, .right, .left⟩,
  ⟨1, .one, .one, .right, .left⟩,
  ⟨0, .zero, .zero, .right, .left⟩,
  ⟨0, .one, .one, .left, .stay⟩,
  ⟨6, .zero, .one, .stay, .stay⟩,
  ⟨6, .one, .zero, .right, .stay⟩,
  ⟨3, .zero, .blank, .stay, .left⟩,
  ⟨6, .blank, .zero, .left, .left⟩,
  ⟨3, .zero, .one, .right, .right⟩,
  ⟨3, .one, .one, .stay, .stay⟩,
  ⟨2, .blank, .blank, .left, .left⟩,
  ⟨2, .zero, .blank, .stay, .right⟩,
  ⟨2, .blank, .one, .left, .stay⟩,
  ⟨6, .zero, .one, .stay, .right⟩,
  ⟨4, .zero, .blank, .right, .left⟩,
  ⟨3, .blank, .zero, .left, .stay⟩,
  ⟨0, .one, .one, .left, .left⟩,
  ⟨5, .blank, .one, .stay, .stay⟩,
  ⟨6, .blank, .zero, .right, .left⟩,
  ⟨1, .one, .one, .right, .stay⟩,
  ⟨5, .blank, .zero, .right, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
