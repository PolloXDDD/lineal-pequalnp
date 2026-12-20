import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨2, .zero, .one, .left, .stay⟩,
  ⟨1, .zero, .one, .right, .stay⟩,
  ⟨0, .one, .one, .stay, .right⟩,
  ⟨6, .one, .one, .right, .left⟩,
  ⟨5, .blank, .blank, .right, .left⟩,
  ⟨2, .zero, .zero, .stay, .left⟩,
  ⟨0, .one, .zero, .left, .left⟩,
  ⟨1, .one, .one, .left, .stay⟩,
  ⟨0, .one, .zero, .right, .left⟩,
  ⟨5, .zero, .zero, .left, .left⟩,
  ⟨2, .blank, .one, .left, .left⟩,
  ⟨2, .one, .one, .left, .stay⟩,
  ⟨5, .zero, .blank, .left, .right⟩,
  ⟨1, .zero, .blank, .right, .right⟩,
  ⟨5, .blank, .blank, .left, .left⟩,
  ⟨3, .blank, .blank, .right, .left⟩,
  ⟨1, .one, .blank, .stay, .right⟩,
  ⟨6, .one, .blank, .left, .left⟩,
  ⟨0, .one, .one, .left, .left⟩,
  ⟨5, .blank, .blank, .stay, .left⟩,
  ⟨4, .zero, .blank, .left, .right⟩,
  ⟨4, .blank, .blank, .right, .stay⟩,
  ⟨0, .one, .one, .stay, .stay⟩,
  ⟨5, .one, .blank, .left, .stay⟩,
  ⟨0, .one, .blank, .right, .left⟩,
  ⟨5, .one, .zero, .stay, .right⟩,
  ⟨5, .zero, .one, .left, .stay⟩,
  ⟨3, .zero, .blank, .right, .left⟩,
  ⟨2, .blank, .blank, .stay, .right⟩,
  ⟨4, .zero, .blank, .stay, .left⟩,
  ⟨2, .zero, .zero, .right, .stay⟩,
  ⟨4, .one, .blank, .right, .stay⟩,
  ⟨4, .one, .blank, .right, .stay⟩,
  ⟨3, .one, .one, .left, .stay⟩,
  ⟨1, .one, .blank, .right, .right⟩,
  ⟨5, .one, .blank, .left, .stay⟩,
  ⟨5, .blank, .blank, .stay, .right⟩,
  ⟨6, .one, .blank, .stay, .left⟩,
  ⟨5, .one, .one, .left, .right⟩,
  ⟨2, .zero, .one, .right, .left⟩,
  ⟨2, .zero, .zero, .right, .stay⟩,
  ⟨3, .blank, .zero, .left, .left⟩,
  ⟨4, .zero, .one, .stay, .left⟩,
  ⟨6, .one, .zero, .left, .left⟩,
  ⟨0, .one, .zero, .left, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
