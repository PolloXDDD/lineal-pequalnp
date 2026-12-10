import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨3, .one, .zero, .right, .left⟩,
  ⟨3, .zero, .one, .right, .stay⟩,
  ⟨0, .blank, .blank, .right, .left⟩,
  ⟨0, .one, .blank, .left, .left⟩,
  ⟨3, .one, .blank, .right, .stay⟩,
  ⟨3, .blank, .one, .stay, .left⟩,
  ⟨1, .one, .one, .left, .stay⟩,
  ⟨0, .zero, .blank, .stay, .stay⟩,
  ⟨0, .blank, .one, .left, .right⟩,
  ⟨4, .blank, .blank, .stay, .right⟩,
  ⟨2, .zero, .blank, .stay, .left⟩,
  ⟨0, .zero, .blank, .stay, .left⟩,
  ⟨0, .blank, .zero, .right, .left⟩,
  ⟨0, .zero, .zero, .stay, .right⟩,
  ⟨4, .one, .one, .stay, .right⟩,
  ⟨2, .zero, .zero, .right, .right⟩,
  ⟨0, .blank, .zero, .left, .stay⟩,
  ⟨4, .one, .zero, .stay, .stay⟩,
  ⟨1, .zero, .blank, .stay, .stay⟩,
  ⟨3, .zero, .zero, .stay, .right⟩,
  ⟨6, .blank, .blank, .left, .right⟩,
  ⟨6, .zero, .zero, .left, .stay⟩,
  ⟨5, .zero, .zero, .stay, .stay⟩,
  ⟨3, .one, .zero, .stay, .stay⟩,
  ⟨3, .zero, .one, .right, .right⟩,
  ⟨1, .one, .one, .stay, .right⟩,
  ⟨0, .blank, .one, .left, .right⟩,
  ⟨3, .one, .zero, .stay, .right⟩,
  ⟨2, .blank, .blank, .stay, .right⟩,
  ⟨5, .one, .zero, .right, .right⟩,
  ⟨2, .blank, .one, .left, .right⟩,
  ⟨0, .blank, .one, .right, .left⟩,
  ⟨6, .blank, .one, .right, .left⟩,
  ⟨2, .zero, .one, .right, .right⟩,
  ⟨2, .one, .one, .stay, .left⟩,
  ⟨3, .one, .one, .right, .stay⟩,
  ⟨4, .blank, .one, .right, .left⟩,
  ⟨1, .one, .one, .left, .right⟩,
  ⟨1, .one, .zero, .right, .left⟩,
  ⟨1, .blank, .zero, .right, .right⟩,
  ⟨6, .one, .zero, .left, .left⟩,
  ⟨6, .blank, .one, .stay, .stay⟩,
  ⟨6, .blank, .zero, .left, .right⟩,
  ⟨4, .blank, .zero, .right, .right⟩,
  ⟨4, .zero, .zero, .stay, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
