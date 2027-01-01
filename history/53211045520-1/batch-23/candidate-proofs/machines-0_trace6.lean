import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨5, .blank, .blank, .right, .right⟩,
  ⟨4, .one, .blank, .right, .stay⟩,
  ⟨1, .blank, .one, .left, .right⟩,
  ⟨1, .zero, .one, .stay, .stay⟩,
  ⟨3, .blank, .zero, .left, .right⟩,
  ⟨0, .one, .blank, .left, .stay⟩,
  ⟨0, .zero, .zero, .stay, .left⟩,
  ⟨6, .blank, .one, .left, .right⟩,
  ⟨6, .blank, .zero, .stay, .right⟩,
  ⟨2, .blank, .blank, .left, .right⟩,
  ⟨1, .zero, .zero, .right, .right⟩,
  ⟨5, .blank, .one, .right, .left⟩,
  ⟨6, .zero, .zero, .stay, .left⟩,
  ⟨4, .zero, .zero, .left, .right⟩,
  ⟨0, .blank, .zero, .right, .right⟩,
  ⟨2, .one, .zero, .stay, .right⟩,
  ⟨4, .one, .zero, .stay, .left⟩,
  ⟨3, .one, .blank, .left, .stay⟩,
  ⟨6, .one, .one, .stay, .left⟩,
  ⟨3, .one, .one, .left, .right⟩,
  ⟨2, .one, .one, .left, .left⟩,
  ⟨1, .blank, .zero, .stay, .left⟩,
  ⟨2, .one, .one, .stay, .left⟩,
  ⟨3, .one, .blank, .right, .stay⟩,
  ⟨4, .zero, .blank, .left, .stay⟩,
  ⟨1, .blank, .one, .stay, .right⟩,
  ⟨3, .blank, .zero, .right, .stay⟩,
  ⟨2, .zero, .blank, .left, .right⟩,
  ⟨3, .zero, .zero, .right, .stay⟩,
  ⟨6, .blank, .blank, .right, .right⟩,
  ⟨3, .zero, .blank, .left, .left⟩,
  ⟨0, .one, .one, .stay, .left⟩,
  ⟨4, .blank, .blank, .stay, .left⟩,
  ⟨4, .zero, .blank, .left, .right⟩,
  ⟨0, .blank, .zero, .stay, .stay⟩,
  ⟨6, .zero, .blank, .stay, .left⟩,
  ⟨0, .zero, .zero, .stay, .right⟩,
  ⟨2, .one, .blank, .left, .stay⟩,
  ⟨4, .blank, .one, .left, .stay⟩,
  ⟨6, .blank, .one, .stay, .stay⟩,
  ⟨6, .zero, .zero, .stay, .left⟩,
  ⟨3, .one, .one, .left, .stay⟩,
  ⟨5, .zero, .one, .stay, .right⟩,
  ⟨1, .zero, .one, .right, .right⟩,
  ⟨5, .zero, .zero, .right, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
