import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨1, .one, .blank, .left, .stay⟩,
  ⟨1, .blank, .zero, .left, .stay⟩,
  ⟨3, .blank, .one, .left, .stay⟩,
  ⟨2, .blank, .blank, .stay, .left⟩,
  ⟨2, .zero, .one, .right, .stay⟩,
  ⟨2, .blank, .zero, .left, .right⟩,
  ⟨4, .blank, .blank, .left, .stay⟩,
  ⟨0, .blank, .zero, .left, .left⟩,
  ⟨0, .blank, .one, .left, .stay⟩,
  ⟨4, .one, .blank, .right, .right⟩,
  ⟨2, .zero, .one, .right, .right⟩,
  ⟨1, .one, .blank, .stay, .right⟩,
  ⟨4, .one, .one, .right, .left⟩,
  ⟨0, .blank, .blank, .right, .left⟩,
  ⟨5, .blank, .zero, .stay, .right⟩,
  ⟨0, .zero, .blank, .left, .stay⟩,
  ⟨1, .blank, .one, .left, .stay⟩,
  ⟨5, .one, .zero, .right, .left⟩,
  ⟨6, .one, .blank, .right, .right⟩,
  ⟨4, .blank, .zero, .left, .right⟩,
  ⟨6, .blank, .zero, .stay, .stay⟩,
  ⟨1, .zero, .blank, .left, .left⟩,
  ⟨1, .one, .blank, .right, .left⟩,
  ⟨2, .zero, .blank, .right, .stay⟩,
  ⟨3, .zero, .zero, .right, .left⟩,
  ⟨0, .one, .zero, .left, .left⟩,
  ⟨2, .one, .zero, .right, .stay⟩,
  ⟨6, .one, .blank, .left, .stay⟩,
  ⟨1, .one, .one, .left, .left⟩,
  ⟨2, .zero, .zero, .left, .right⟩,
  ⟨6, .one, .one, .left, .right⟩,
  ⟨1, .blank, .blank, .right, .stay⟩,
  ⟨2, .one, .blank, .left, .stay⟩,
  ⟨5, .blank, .blank, .stay, .left⟩,
  ⟨4, .one, .one, .left, .left⟩,
  ⟨1, .one, .one, .stay, .left⟩,
  ⟨5, .zero, .zero, .stay, .left⟩,
  ⟨5, .zero, .blank, .right, .left⟩,
  ⟨2, .blank, .one, .left, .left⟩,
  ⟨1, .zero, .blank, .left, .stay⟩,
  ⟨6, .zero, .one, .right, .stay⟩,
  ⟨5, .blank, .one, .stay, .right⟩,
  ⟨4, .blank, .zero, .stay, .stay⟩,
  ⟨5, .zero, .one, .stay, .stay⟩,
  ⟨0, .blank, .one, .right, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
