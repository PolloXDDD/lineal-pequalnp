import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨4, .blank, .blank, .stay, .left⟩,
  ⟨4, .one, .blank, .right, .stay⟩,
  ⟨3, .zero, .blank, .left, .right⟩,
  ⟨0, .one, .one, .left, .right⟩,
  ⟨3, .one, .blank, .stay, .left⟩,
  ⟨0, .zero, .blank, .right, .left⟩,
  ⟨5, .blank, .one, .stay, .stay⟩,
  ⟨6, .blank, .one, .right, .right⟩,
  ⟨2, .zero, .blank, .stay, .right⟩,
  ⟨0, .blank, .one, .left, .right⟩,
  ⟨4, .one, .zero, .left, .left⟩,
  ⟨6, .zero, .blank, .left, .right⟩,
  ⟨4, .one, .zero, .right, .stay⟩,
  ⟨2, .zero, .blank, .right, .stay⟩,
  ⟨5, .zero, .one, .right, .stay⟩,
  ⟨0, .one, .blank, .left, .right⟩,
  ⟨1, .one, .blank, .right, .left⟩,
  ⟨2, .blank, .blank, .stay, .right⟩,
  ⟨0, .zero, .one, .right, .stay⟩,
  ⟨2, .blank, .blank, .left, .stay⟩,
  ⟨1, .zero, .blank, .stay, .right⟩,
  ⟨1, .zero, .zero, .left, .right⟩,
  ⟨2, .one, .zero, .left, .right⟩,
  ⟨1, .zero, .blank, .left, .right⟩,
  ⟨6, .one, .blank, .stay, .right⟩,
  ⟨1, .blank, .one, .right, .right⟩,
  ⟨6, .one, .zero, .stay, .stay⟩,
  ⟨1, .one, .blank, .stay, .right⟩,
  ⟨5, .blank, .zero, .left, .stay⟩,
  ⟨0, .one, .one, .right, .left⟩,
  ⟨4, .zero, .zero, .right, .right⟩,
  ⟨4, .zero, .one, .right, .stay⟩,
  ⟨6, .one, .zero, .right, .left⟩,
  ⟨4, .zero, .blank, .right, .right⟩,
  ⟨5, .zero, .zero, .stay, .stay⟩,
  ⟨6, .blank, .blank, .left, .left⟩,
  ⟨0, .blank, .one, .left, .stay⟩,
  ⟨6, .zero, .one, .right, .right⟩,
  ⟨2, .blank, .one, .left, .right⟩,
  ⟨5, .blank, .blank, .right, .right⟩,
  ⟨2, .zero, .one, .stay, .left⟩,
  ⟨4, .one, .blank, .right, .left⟩,
  ⟨3, .zero, .blank, .stay, .right⟩,
  ⟨2, .blank, .zero, .stay, .left⟩,
  ⟨0, .blank, .one, .stay, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
