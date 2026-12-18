import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨0, .zero, .blank, .left, .stay⟩,
  ⟨5, .one, .one, .stay, .left⟩,
  ⟨3, .blank, .blank, .stay, .right⟩,
  ⟨6, .one, .blank, .right, .right⟩,
  ⟨1, .blank, .one, .left, .left⟩,
  ⟨0, .one, .blank, .left, .right⟩,
  ⟨6, .blank, .blank, .right, .right⟩,
  ⟨4, .one, .zero, .right, .left⟩,
  ⟨3, .blank, .one, .stay, .left⟩,
  ⟨1, .one, .one, .left, .stay⟩,
  ⟨3, .one, .blank, .right, .left⟩,
  ⟨4, .blank, .blank, .stay, .stay⟩,
  ⟨2, .one, .blank, .left, .left⟩,
  ⟨6, .zero, .one, .right, .left⟩,
  ⟨5, .blank, .zero, .right, .stay⟩,
  ⟨5, .blank, .blank, .left, .left⟩,
  ⟨4, .one, .blank, .stay, .stay⟩,
  ⟨1, .one, .blank, .right, .stay⟩,
  ⟨2, .blank, .blank, .left, .right⟩,
  ⟨0, .one, .blank, .right, .left⟩,
  ⟨0, .blank, .zero, .left, .stay⟩,
  ⟨1, .zero, .zero, .right, .left⟩,
  ⟨2, .blank, .zero, .right, .stay⟩,
  ⟨5, .one, .one, .left, .right⟩,
  ⟨4, .zero, .zero, .left, .left⟩,
  ⟨5, .zero, .zero, .stay, .left⟩,
  ⟨0, .blank, .zero, .right, .left⟩,
  ⟨6, .one, .zero, .left, .stay⟩,
  ⟨0, .one, .zero, .right, .stay⟩,
  ⟨0, .blank, .zero, .right, .left⟩,
  ⟨5, .blank, .zero, .right, .stay⟩,
  ⟨2, .blank, .zero, .right, .stay⟩,
  ⟨6, .zero, .one, .stay, .left⟩,
  ⟨0, .zero, .blank, .right, .stay⟩,
  ⟨0, .zero, .zero, .stay, .right⟩,
  ⟨6, .zero, .zero, .right, .right⟩,
  ⟨4, .blank, .zero, .stay, .left⟩,
  ⟨6, .blank, .zero, .right, .left⟩,
  ⟨3, .blank, .zero, .stay, .stay⟩,
  ⟨1, .zero, .blank, .right, .stay⟩,
  ⟨1, .blank, .zero, .right, .left⟩,
  ⟨3, .zero, .one, .right, .right⟩,
  ⟨1, .blank, .blank, .right, .left⟩,
  ⟨3, .one, .one, .right, .left⟩,
  ⟨2, .zero, .zero, .stay, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
