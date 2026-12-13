import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨5, .zero, .blank, .left, .left⟩,
  ⟨3, .zero, .zero, .stay, .right⟩,
  ⟨0, .zero, .zero, .left, .right⟩,
  ⟨1, .blank, .one, .left, .right⟩,
  ⟨6, .blank, .one, .stay, .right⟩,
  ⟨3, .zero, .blank, .right, .stay⟩,
  ⟨2, .one, .zero, .stay, .right⟩,
  ⟨0, .zero, .one, .right, .right⟩,
  ⟨2, .one, .blank, .right, .left⟩,
  ⟨5, .blank, .zero, .left, .stay⟩,
  ⟨6, .zero, .blank, .right, .left⟩,
  ⟨4, .zero, .zero, .left, .right⟩,
  ⟨1, .zero, .one, .left, .left⟩,
  ⟨6, .zero, .blank, .right, .right⟩,
  ⟨4, .blank, .one, .stay, .stay⟩,
  ⟨5, .blank, .blank, .left, .stay⟩,
  ⟨2, .blank, .one, .left, .right⟩,
  ⟨2, .blank, .blank, .stay, .stay⟩,
  ⟨3, .zero, .zero, .left, .left⟩,
  ⟨4, .one, .blank, .right, .stay⟩,
  ⟨6, .one, .one, .stay, .left⟩,
  ⟨3, .one, .blank, .right, .stay⟩,
  ⟨2, .zero, .zero, .right, .right⟩,
  ⟨5, .zero, .blank, .right, .stay⟩,
  ⟨2, .zero, .zero, .stay, .right⟩,
  ⟨6, .zero, .one, .right, .right⟩,
  ⟨6, .zero, .one, .stay, .left⟩,
  ⟨5, .zero, .zero, .right, .right⟩,
  ⟨4, .zero, .zero, .left, .left⟩,
  ⟨4, .one, .blank, .right, .stay⟩,
  ⟨6, .one, .blank, .right, .stay⟩,
  ⟨1, .one, .one, .right, .stay⟩,
  ⟨5, .zero, .one, .right, .right⟩,
  ⟨2, .one, .blank, .left, .right⟩,
  ⟨3, .one, .blank, .left, .stay⟩,
  ⟨1, .blank, .one, .stay, .left⟩,
  ⟨4, .zero, .zero, .stay, .left⟩,
  ⟨6, .one, .blank, .left, .left⟩,
  ⟨4, .blank, .one, .right, .right⟩,
  ⟨1, .blank, .blank, .stay, .right⟩,
  ⟨0, .zero, .one, .right, .stay⟩,
  ⟨0, .zero, .zero, .left, .right⟩,
  ⟨0, .zero, .blank, .stay, .right⟩,
  ⟨6, .zero, .zero, .right, .right⟩,
  ⟨4, .zero, .zero, .left, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
