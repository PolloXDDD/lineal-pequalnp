import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨6, .one, .one, .left, .left⟩,
  ⟨5, .blank, .blank, .right, .right⟩,
  ⟨4, .blank, .blank, .stay, .stay⟩,
  ⟨4, .zero, .one, .right, .right⟩,
  ⟨4, .zero, .zero, .right, .left⟩,
  ⟨0, .blank, .blank, .stay, .stay⟩,
  ⟨3, .zero, .zero, .right, .left⟩,
  ⟨0, .zero, .zero, .stay, .left⟩,
  ⟨3, .one, .blank, .right, .left⟩,
  ⟨0, .zero, .one, .left, .right⟩,
  ⟨4, .one, .blank, .left, .right⟩,
  ⟨1, .blank, .blank, .stay, .right⟩,
  ⟨6, .zero, .zero, .stay, .left⟩,
  ⟨2, .zero, .zero, .right, .stay⟩,
  ⟨4, .blank, .zero, .stay, .right⟩,
  ⟨2, .zero, .zero, .left, .stay⟩,
  ⟨2, .blank, .zero, .left, .stay⟩,
  ⟨1, .zero, .one, .right, .stay⟩,
  ⟨2, .zero, .blank, .left, .right⟩,
  ⟨1, .one, .zero, .left, .right⟩,
  ⟨3, .zero, .one, .left, .left⟩,
  ⟨6, .one, .one, .right, .right⟩,
  ⟨3, .one, .blank, .left, .stay⟩,
  ⟨1, .zero, .one, .left, .left⟩,
  ⟨2, .blank, .one, .stay, .left⟩,
  ⟨3, .one, .one, .stay, .left⟩,
  ⟨5, .one, .blank, .stay, .stay⟩,
  ⟨0, .zero, .blank, .stay, .stay⟩,
  ⟨3, .blank, .zero, .stay, .left⟩,
  ⟨2, .one, .one, .left, .right⟩,
  ⟨3, .one, .one, .right, .left⟩,
  ⟨0, .zero, .one, .right, .left⟩,
  ⟨1, .one, .one, .stay, .left⟩,
  ⟨1, .blank, .blank, .right, .left⟩,
  ⟨5, .blank, .zero, .left, .left⟩,
  ⟨6, .one, .zero, .left, .right⟩,
  ⟨4, .one, .one, .stay, .stay⟩,
  ⟨0, .one, .one, .stay, .left⟩,
  ⟨3, .one, .one, .left, .right⟩,
  ⟨3, .blank, .zero, .stay, .right⟩,
  ⟨3, .blank, .one, .right, .stay⟩,
  ⟨6, .blank, .zero, .left, .left⟩,
  ⟨6, .blank, .zero, .right, .stay⟩,
  ⟨2, .zero, .one, .left, .stay⟩,
  ⟨0, .one, .blank, .left, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
