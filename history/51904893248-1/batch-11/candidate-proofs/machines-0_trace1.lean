import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨1, .zero, .blank, .right, .right⟩,
  ⟨1, .one, .blank, .right, .stay⟩,
  ⟨0, .zero, .blank, .right, .left⟩,
  ⟨0, .zero, .blank, .left, .stay⟩,
  ⟨6, .zero, .one, .stay, .right⟩,
  ⟨0, .one, .one, .stay, .right⟩,
  ⟨3, .zero, .blank, .stay, .stay⟩,
  ⟨6, .zero, .zero, .right, .right⟩,
  ⟨1, .zero, .zero, .right, .stay⟩,
  ⟨2, .blank, .one, .left, .right⟩,
  ⟨6, .blank, .zero, .left, .right⟩,
  ⟨3, .zero, .one, .left, .stay⟩,
  ⟨0, .zero, .blank, .right, .stay⟩,
  ⟨5, .blank, .zero, .right, .stay⟩,
  ⟨2, .zero, .blank, .right, .right⟩,
  ⟨0, .zero, .blank, .left, .right⟩,
  ⟨1, .zero, .blank, .left, .left⟩,
  ⟨4, .zero, .zero, .left, .stay⟩,
  ⟨3, .one, .one, .right, .stay⟩,
  ⟨0, .blank, .zero, .left, .right⟩,
  ⟨3, .blank, .zero, .right, .left⟩,
  ⟨6, .zero, .zero, .right, .stay⟩,
  ⟨2, .one, .zero, .left, .right⟩,
  ⟨0, .one, .one, .right, .stay⟩,
  ⟨4, .zero, .zero, .stay, .left⟩,
  ⟨2, .one, .one, .right, .stay⟩,
  ⟨4, .one, .one, .left, .right⟩,
  ⟨6, .zero, .zero, .left, .stay⟩,
  ⟨1, .zero, .blank, .left, .left⟩,
  ⟨2, .blank, .one, .right, .right⟩,
  ⟨1, .zero, .one, .right, .left⟩,
  ⟨0, .one, .zero, .left, .right⟩,
  ⟨1, .zero, .blank, .left, .right⟩,
  ⟨0, .one, .zero, .left, .left⟩,
  ⟨2, .zero, .one, .right, .left⟩,
  ⟨2, .one, .zero, .stay, .right⟩,
  ⟨1, .zero, .zero, .left, .right⟩,
  ⟨5, .one, .zero, .left, .left⟩,
  ⟨4, .blank, .zero, .stay, .right⟩,
  ⟨1, .zero, .zero, .right, .left⟩,
  ⟨3, .one, .zero, .stay, .left⟩,
  ⟨2, .one, .one, .stay, .right⟩,
  ⟨3, .blank, .blank, .right, .left⟩,
  ⟨5, .zero, .blank, .left, .left⟩,
  ⟨4, .blank, .blank, .stay, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
