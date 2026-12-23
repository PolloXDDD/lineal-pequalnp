import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨3, .zero, .blank, .stay, .right⟩,
  ⟨0, .one, .zero, .right, .left⟩,
  ⟨4, .one, .blank, .stay, .stay⟩,
  ⟨1, .one, .zero, .stay, .left⟩,
  ⟨4, .one, .one, .stay, .left⟩,
  ⟨6, .blank, .one, .left, .stay⟩,
  ⟨2, .zero, .blank, .left, .right⟩,
  ⟨1, .one, .blank, .left, .stay⟩,
  ⟨0, .zero, .one, .right, .stay⟩,
  ⟨2, .one, .zero, .stay, .stay⟩,
  ⟨4, .zero, .zero, .stay, .left⟩,
  ⟨6, .zero, .zero, .left, .left⟩,
  ⟨0, .blank, .zero, .right, .stay⟩,
  ⟨0, .blank, .one, .right, .left⟩,
  ⟨5, .blank, .one, .right, .stay⟩,
  ⟨1, .blank, .one, .stay, .left⟩,
  ⟨4, .blank, .blank, .left, .right⟩,
  ⟨2, .zero, .blank, .right, .left⟩,
  ⟨3, .zero, .zero, .left, .right⟩,
  ⟨3, .one, .one, .right, .left⟩,
  ⟨3, .zero, .one, .left, .stay⟩,
  ⟨1, .blank, .one, .right, .right⟩,
  ⟨2, .blank, .one, .stay, .right⟩,
  ⟨4, .one, .blank, .right, .right⟩,
  ⟨2, .blank, .blank, .right, .right⟩,
  ⟨0, .zero, .blank, .stay, .stay⟩,
  ⟨3, .zero, .blank, .stay, .right⟩,
  ⟨3, .one, .zero, .left, .left⟩,
  ⟨3, .blank, .blank, .right, .stay⟩,
  ⟨3, .one, .zero, .stay, .right⟩,
  ⟨5, .one, .blank, .left, .right⟩,
  ⟨2, .zero, .one, .stay, .left⟩,
  ⟨3, .blank, .blank, .stay, .stay⟩,
  ⟨5, .zero, .one, .right, .left⟩,
  ⟨5, .zero, .blank, .left, .left⟩,
  ⟨6, .zero, .blank, .left, .stay⟩,
  ⟨1, .blank, .zero, .left, .right⟩,
  ⟨2, .one, .blank, .stay, .right⟩,
  ⟨4, .blank, .one, .left, .left⟩,
  ⟨2, .blank, .blank, .stay, .right⟩,
  ⟨1, .one, .one, .left, .left⟩,
  ⟨0, .zero, .zero, .stay, .left⟩,
  ⟨5, .blank, .one, .stay, .right⟩,
  ⟨2, .zero, .zero, .right, .stay⟩,
  ⟨1, .one, .blank, .right, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
