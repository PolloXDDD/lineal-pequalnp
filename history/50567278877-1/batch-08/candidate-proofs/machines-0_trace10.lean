import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨4, .one, .zero, .stay, .right⟩,
  ⟨3, .blank, .zero, .stay, .left⟩,
  ⟨4, .blank, .zero, .stay, .stay⟩,
  ⟨1, .zero, .blank, .stay, .stay⟩,
  ⟨2, .one, .zero, .stay, .stay⟩,
  ⟨2, .blank, .one, .stay, .right⟩,
  ⟨6, .zero, .blank, .stay, .right⟩,
  ⟨0, .one, .one, .stay, .left⟩,
  ⟨5, .blank, .zero, .stay, .stay⟩,
  ⟨3, .zero, .blank, .left, .left⟩,
  ⟨4, .one, .one, .left, .left⟩,
  ⟨3, .one, .blank, .right, .right⟩,
  ⟨6, .blank, .blank, .left, .left⟩,
  ⟨4, .one, .zero, .right, .stay⟩,
  ⟨6, .blank, .zero, .right, .stay⟩,
  ⟨1, .one, .blank, .stay, .right⟩,
  ⟨0, .blank, .blank, .stay, .left⟩,
  ⟨5, .blank, .zero, .left, .left⟩,
  ⟨1, .one, .blank, .left, .left⟩,
  ⟨3, .one, .one, .left, .left⟩,
  ⟨1, .blank, .blank, .left, .right⟩,
  ⟨2, .blank, .zero, .stay, .left⟩,
  ⟨4, .one, .zero, .stay, .left⟩,
  ⟨3, .one, .blank, .stay, .right⟩,
  ⟨6, .blank, .one, .right, .left⟩,
  ⟨0, .one, .one, .left, .right⟩,
  ⟨1, .blank, .zero, .left, .right⟩,
  ⟨4, .zero, .blank, .left, .stay⟩,
  ⟨6, .one, .blank, .left, .right⟩,
  ⟨4, .blank, .blank, .right, .right⟩,
  ⟨3, .zero, .blank, .left, .stay⟩,
  ⟨1, .blank, .zero, .right, .stay⟩,
  ⟨0, .zero, .blank, .right, .right⟩,
  ⟨6, .one, .blank, .right, .left⟩,
  ⟨5, .blank, .one, .left, .stay⟩,
  ⟨1, .zero, .one, .left, .left⟩,
  ⟨0, .zero, .one, .stay, .left⟩,
  ⟨0, .zero, .one, .right, .stay⟩,
  ⟨6, .one, .blank, .stay, .right⟩,
  ⟨0, .blank, .blank, .stay, .stay⟩,
  ⟨0, .blank, .zero, .left, .right⟩,
  ⟨1, .blank, .one, .left, .stay⟩,
  ⟨6, .blank, .one, .left, .left⟩,
  ⟨3, .zero, .zero, .right, .left⟩,
  ⟨3, .blank, .one, .stay, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
