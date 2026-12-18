import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨4, .zero, .one, .right, .right⟩,
  ⟨6, .zero, .zero, .right, .left⟩,
  ⟨5, .zero, .blank, .right, .stay⟩,
  ⟨6, .one, .zero, .left, .stay⟩,
  ⟨2, .blank, .zero, .left, .left⟩,
  ⟨5, .one, .blank, .stay, .left⟩,
  ⟨6, .blank, .blank, .right, .left⟩,
  ⟨1, .one, .blank, .right, .stay⟩,
  ⟨6, .one, .zero, .right, .left⟩,
  ⟨4, .one, .zero, .right, .right⟩,
  ⟨3, .zero, .zero, .stay, .stay⟩,
  ⟨6, .blank, .zero, .right, .right⟩,
  ⟨4, .one, .blank, .right, .stay⟩,
  ⟨4, .blank, .one, .left, .left⟩,
  ⟨4, .one, .zero, .right, .stay⟩,
  ⟨5, .zero, .one, .left, .right⟩,
  ⟨0, .blank, .blank, .stay, .stay⟩,
  ⟨6, .zero, .blank, .right, .stay⟩,
  ⟨5, .blank, .one, .left, .left⟩,
  ⟨0, .blank, .zero, .left, .stay⟩,
  ⟨5, .one, .zero, .left, .left⟩,
  ⟨2, .blank, .one, .right, .right⟩,
  ⟨6, .blank, .blank, .right, .left⟩,
  ⟨4, .zero, .one, .right, .right⟩,
  ⟨0, .zero, .one, .left, .right⟩,
  ⟨2, .zero, .zero, .stay, .right⟩,
  ⟨3, .blank, .zero, .left, .right⟩,
  ⟨1, .blank, .blank, .right, .stay⟩,
  ⟨4, .blank, .one, .stay, .left⟩,
  ⟨4, .one, .zero, .stay, .right⟩,
  ⟨2, .one, .blank, .left, .right⟩,
  ⟨1, .zero, .blank, .stay, .left⟩,
  ⟨2, .zero, .blank, .left, .left⟩,
  ⟨0, .blank, .zero, .right, .stay⟩,
  ⟨1, .zero, .blank, .right, .stay⟩,
  ⟨1, .blank, .blank, .right, .left⟩,
  ⟨0, .blank, .blank, .right, .right⟩,
  ⟨5, .one, .blank, .stay, .right⟩,
  ⟨3, .blank, .blank, .left, .right⟩,
  ⟨3, .blank, .blank, .right, .right⟩,
  ⟨0, .blank, .blank, .left, .left⟩,
  ⟨1, .zero, .zero, .right, .left⟩,
  ⟨0, .one, .blank, .right, .stay⟩,
  ⟨1, .zero, .blank, .stay, .stay⟩,
  ⟨6, .zero, .blank, .stay, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
