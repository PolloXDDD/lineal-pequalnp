import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨2, .blank, .zero, .stay, .left⟩,
  ⟨6, .one, .one, .right, .stay⟩,
  ⟨4, .zero, .blank, .left, .left⟩,
  ⟨6, .zero, .one, .left, .stay⟩,
  ⟨1, .blank, .zero, .left, .stay⟩,
  ⟨3, .one, .one, .right, .right⟩,
  ⟨5, .blank, .zero, .left, .stay⟩,
  ⟨4, .zero, .zero, .stay, .left⟩,
  ⟨0, .blank, .blank, .stay, .stay⟩,
  ⟨2, .one, .zero, .right, .stay⟩,
  ⟨6, .one, .blank, .stay, .left⟩,
  ⟨6, .zero, .zero, .stay, .stay⟩,
  ⟨4, .zero, .zero, .stay, .left⟩,
  ⟨1, .one, .zero, .stay, .left⟩,
  ⟨2, .one, .zero, .right, .right⟩,
  ⟨3, .blank, .blank, .stay, .right⟩,
  ⟨1, .one, .blank, .right, .left⟩,
  ⟨5, .one, .one, .stay, .stay⟩,
  ⟨1, .blank, .blank, .right, .right⟩,
  ⟨0, .zero, .blank, .stay, .stay⟩,
  ⟨1, .blank, .blank, .left, .right⟩,
  ⟨5, .blank, .one, .stay, .right⟩,
  ⟨1, .blank, .blank, .left, .left⟩,
  ⟨1, .zero, .one, .stay, .stay⟩,
  ⟨0, .one, .zero, .left, .right⟩,
  ⟨4, .zero, .blank, .left, .stay⟩,
  ⟨4, .one, .one, .right, .right⟩,
  ⟨2, .zero, .one, .left, .right⟩,
  ⟨1, .zero, .blank, .stay, .stay⟩,
  ⟨0, .zero, .blank, .stay, .stay⟩,
  ⟨6, .blank, .zero, .left, .right⟩,
  ⟨4, .zero, .one, .right, .stay⟩,
  ⟨2, .one, .one, .left, .right⟩,
  ⟨5, .zero, .one, .left, .right⟩,
  ⟨6, .one, .zero, .stay, .stay⟩,
  ⟨0, .one, .zero, .left, .right⟩,
  ⟨6, .one, .blank, .right, .stay⟩,
  ⟨0, .one, .zero, .left, .left⟩,
  ⟨3, .one, .zero, .stay, .stay⟩,
  ⟨0, .one, .one, .right, .left⟩,
  ⟨5, .one, .one, .left, .left⟩,
  ⟨0, .one, .blank, .left, .left⟩,
  ⟨3, .zero, .one, .stay, .left⟩,
  ⟨6, .one, .blank, .left, .stay⟩,
  ⟨2, .zero, .one, .stay, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
