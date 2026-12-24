import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨1, .zero, .zero, .stay, .right⟩,
  ⟨0, .zero, .zero, .stay, .stay⟩,
  ⟨5, .zero, .zero, .left, .left⟩,
  ⟨1, .one, .zero, .left, .right⟩,
  ⟨4, .zero, .zero, .right, .left⟩,
  ⟨0, .one, .blank, .left, .stay⟩,
  ⟨0, .zero, .zero, .left, .right⟩,
  ⟨4, .one, .zero, .right, .stay⟩,
  ⟨1, .blank, .blank, .stay, .left⟩,
  ⟨1, .one, .zero, .stay, .right⟩,
  ⟨0, .blank, .one, .left, .left⟩,
  ⟨6, .one, .one, .left, .left⟩,
  ⟨4, .blank, .one, .stay, .stay⟩,
  ⟨0, .one, .zero, .stay, .right⟩,
  ⟨6, .blank, .one, .right, .stay⟩,
  ⟨0, .zero, .blank, .left, .stay⟩,
  ⟨5, .blank, .blank, .right, .left⟩,
  ⟨2, .blank, .zero, .stay, .left⟩,
  ⟨3, .blank, .zero, .right, .stay⟩,
  ⟨5, .zero, .zero, .right, .stay⟩,
  ⟨2, .zero, .one, .stay, .stay⟩,
  ⟨1, .zero, .one, .left, .stay⟩,
  ⟨5, .blank, .blank, .left, .stay⟩,
  ⟨2, .one, .zero, .right, .left⟩,
  ⟨0, .blank, .blank, .stay, .right⟩,
  ⟨6, .blank, .zero, .right, .stay⟩,
  ⟨4, .one, .one, .stay, .left⟩,
  ⟨5, .one, .blank, .right, .right⟩,
  ⟨1, .blank, .one, .stay, .left⟩,
  ⟨0, .one, .blank, .stay, .right⟩,
  ⟨1, .blank, .zero, .left, .stay⟩,
  ⟨6, .zero, .zero, .stay, .stay⟩,
  ⟨6, .one, .blank, .left, .stay⟩,
  ⟨6, .blank, .one, .right, .left⟩,
  ⟨3, .one, .zero, .left, .stay⟩,
  ⟨2, .one, .zero, .left, .right⟩,
  ⟨3, .blank, .one, .right, .left⟩,
  ⟨4, .one, .one, .left, .left⟩,
  ⟨2, .zero, .zero, .stay, .right⟩,
  ⟨2, .zero, .one, .stay, .left⟩,
  ⟨2, .blank, .one, .stay, .left⟩,
  ⟨1, .one, .zero, .right, .left⟩,
  ⟨2, .zero, .blank, .left, .left⟩,
  ⟨5, .zero, .one, .stay, .right⟩,
  ⟨5, .zero, .blank, .left, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
