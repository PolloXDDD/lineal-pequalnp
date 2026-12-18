import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨0, .one, .blank, .stay, .left⟩,
  ⟨1, .blank, .one, .right, .left⟩,
  ⟨1, .blank, .one, .left, .stay⟩,
  ⟨6, .zero, .one, .stay, .right⟩,
  ⟨5, .one, .one, .right, .stay⟩,
  ⟨6, .one, .zero, .right, .left⟩,
  ⟨2, .one, .one, .stay, .stay⟩,
  ⟨0, .one, .one, .right, .left⟩,
  ⟨1, .zero, .blank, .left, .stay⟩,
  ⟨6, .zero, .one, .right, .stay⟩,
  ⟨6, .zero, .zero, .stay, .right⟩,
  ⟨0, .blank, .blank, .left, .right⟩,
  ⟨4, .zero, .blank, .stay, .right⟩,
  ⟨4, .zero, .zero, .left, .right⟩,
  ⟨1, .blank, .one, .left, .stay⟩,
  ⟨4, .zero, .one, .left, .stay⟩,
  ⟨5, .one, .blank, .stay, .right⟩,
  ⟨3, .blank, .one, .left, .right⟩,
  ⟨3, .blank, .one, .left, .stay⟩,
  ⟨2, .blank, .blank, .left, .right⟩,
  ⟨1, .one, .one, .right, .stay⟩,
  ⟨5, .blank, .one, .stay, .right⟩,
  ⟨3, .zero, .one, .left, .left⟩,
  ⟨0, .one, .zero, .stay, .stay⟩,
  ⟨1, .one, .blank, .left, .stay⟩,
  ⟨4, .zero, .zero, .left, .right⟩,
  ⟨4, .blank, .zero, .left, .right⟩,
  ⟨3, .one, .blank, .left, .stay⟩,
  ⟨6, .blank, .zero, .stay, .left⟩,
  ⟨1, .blank, .one, .right, .stay⟩,
  ⟨0, .one, .zero, .left, .stay⟩,
  ⟨5, .blank, .one, .stay, .stay⟩,
  ⟨3, .blank, .blank, .right, .left⟩,
  ⟨2, .one, .blank, .stay, .left⟩,
  ⟨5, .zero, .one, .left, .right⟩,
  ⟨3, .zero, .zero, .left, .stay⟩,
  ⟨4, .zero, .zero, .stay, .right⟩,
  ⟨0, .blank, .zero, .stay, .stay⟩,
  ⟨2, .blank, .one, .left, .left⟩,
  ⟨2, .blank, .zero, .stay, .stay⟩,
  ⟨4, .blank, .blank, .right, .stay⟩,
  ⟨5, .one, .blank, .stay, .right⟩,
  ⟨2, .blank, .one, .stay, .right⟩,
  ⟨2, .blank, .blank, .left, .stay⟩,
  ⟨0, .blank, .zero, .left, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
