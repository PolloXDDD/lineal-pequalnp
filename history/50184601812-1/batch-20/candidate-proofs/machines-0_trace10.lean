import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨1, .blank, .blank, .stay, .right⟩,
  ⟨6, .blank, .one, .left, .left⟩,
  ⟨3, .zero, .one, .right, .stay⟩,
  ⟨0, .blank, .zero, .stay, .left⟩,
  ⟨0, .zero, .zero, .right, .stay⟩,
  ⟨6, .zero, .zero, .left, .right⟩,
  ⟨1, .zero, .blank, .stay, .right⟩,
  ⟨4, .blank, .zero, .right, .stay⟩,
  ⟨0, .one, .one, .stay, .right⟩,
  ⟨2, .one, .zero, .stay, .right⟩,
  ⟨5, .zero, .one, .left, .left⟩,
  ⟨2, .zero, .blank, .right, .right⟩,
  ⟨5, .one, .zero, .left, .left⟩,
  ⟨1, .blank, .blank, .stay, .left⟩,
  ⟨0, .one, .zero, .right, .left⟩,
  ⟨3, .one, .blank, .stay, .stay⟩,
  ⟨5, .one, .zero, .stay, .left⟩,
  ⟨1, .one, .zero, .right, .left⟩,
  ⟨3, .one, .blank, .stay, .left⟩,
  ⟨5, .blank, .one, .stay, .stay⟩,
  ⟨3, .one, .zero, .right, .stay⟩,
  ⟨3, .zero, .blank, .right, .right⟩,
  ⟨4, .one, .zero, .stay, .left⟩,
  ⟨5, .one, .blank, .stay, .stay⟩,
  ⟨5, .one, .blank, .stay, .stay⟩,
  ⟨0, .one, .blank, .left, .stay⟩,
  ⟨1, .one, .zero, .stay, .left⟩,
  ⟨0, .blank, .blank, .right, .right⟩,
  ⟨0, .one, .one, .left, .stay⟩,
  ⟨6, .zero, .zero, .right, .right⟩,
  ⟨5, .blank, .one, .right, .left⟩,
  ⟨1, .one, .one, .left, .right⟩,
  ⟨2, .blank, .one, .stay, .left⟩,
  ⟨2, .one, .one, .left, .stay⟩,
  ⟨3, .zero, .zero, .stay, .left⟩,
  ⟨2, .zero, .blank, .stay, .stay⟩,
  ⟨2, .blank, .zero, .right, .left⟩,
  ⟨1, .zero, .zero, .right, .left⟩,
  ⟨0, .blank, .blank, .stay, .left⟩,
  ⟨4, .zero, .zero, .right, .left⟩,
  ⟨4, .blank, .one, .stay, .right⟩,
  ⟨2, .blank, .one, .right, .left⟩,
  ⟨4, .one, .one, .left, .right⟩,
  ⟨5, .one, .one, .stay, .left⟩,
  ⟨0, .blank, .blank, .left, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
