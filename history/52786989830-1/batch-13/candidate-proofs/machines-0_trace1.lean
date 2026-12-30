import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨3, .blank, .one, .stay, .stay⟩,
  ⟨4, .one, .blank, .stay, .right⟩,
  ⟨6, .zero, .one, .stay, .right⟩,
  ⟨4, .blank, .blank, .stay, .right⟩,
  ⟨0, .zero, .blank, .stay, .stay⟩,
  ⟨0, .blank, .blank, .left, .left⟩,
  ⟨3, .blank, .zero, .stay, .left⟩,
  ⟨4, .one, .blank, .left, .left⟩,
  ⟨1, .one, .one, .right, .stay⟩,
  ⟨2, .one, .one, .right, .stay⟩,
  ⟨1, .one, .one, .left, .left⟩,
  ⟨3, .zero, .zero, .left, .stay⟩,
  ⟨6, .zero, .one, .left, .stay⟩,
  ⟨4, .zero, .one, .stay, .right⟩,
  ⟨3, .blank, .blank, .left, .right⟩,
  ⟨0, .zero, .blank, .right, .stay⟩,
  ⟨6, .one, .zero, .stay, .left⟩,
  ⟨2, .zero, .zero, .right, .stay⟩,
  ⟨5, .blank, .one, .left, .left⟩,
  ⟨6, .zero, .one, .left, .left⟩,
  ⟨6, .zero, .one, .right, .stay⟩,
  ⟨6, .blank, .zero, .left, .stay⟩,
  ⟨0, .blank, .zero, .stay, .stay⟩,
  ⟨6, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .blank, .left, .right⟩,
  ⟨4, .blank, .zero, .left, .left⟩,
  ⟨3, .one, .zero, .right, .left⟩,
  ⟨0, .zero, .one, .left, .left⟩,
  ⟨1, .one, .blank, .left, .right⟩,
  ⟨3, .one, .one, .right, .stay⟩,
  ⟨1, .zero, .blank, .stay, .stay⟩,
  ⟨4, .blank, .one, .right, .right⟩,
  ⟨2, .one, .zero, .left, .stay⟩,
  ⟨6, .zero, .blank, .stay, .right⟩,
  ⟨5, .blank, .one, .right, .left⟩,
  ⟨0, .zero, .one, .stay, .left⟩,
  ⟨6, .one, .one, .left, .right⟩,
  ⟨4, .blank, .one, .left, .left⟩,
  ⟨0, .one, .blank, .right, .stay⟩,
  ⟨4, .blank, .one, .left, .stay⟩,
  ⟨6, .zero, .one, .right, .left⟩,
  ⟨6, .blank, .zero, .right, .right⟩,
  ⟨3, .one, .zero, .stay, .right⟩,
  ⟨4, .zero, .one, .left, .right⟩,
  ⟨1, .zero, .one, .stay, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
