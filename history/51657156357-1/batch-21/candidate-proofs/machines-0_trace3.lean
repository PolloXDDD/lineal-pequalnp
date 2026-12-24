import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨0, .one, .blank, .right, .stay⟩,
  ⟨1, .one, .blank, .left, .stay⟩,
  ⟨3, .zero, .one, .left, .stay⟩,
  ⟨2, .zero, .one, .right, .stay⟩,
  ⟨6, .zero, .one, .left, .left⟩,
  ⟨5, .one, .one, .left, .left⟩,
  ⟨2, .blank, .zero, .right, .left⟩,
  ⟨4, .zero, .blank, .right, .right⟩,
  ⟨0, .blank, .zero, .left, .left⟩,
  ⟨0, .blank, .one, .stay, .left⟩,
  ⟨4, .blank, .zero, .right, .stay⟩,
  ⟨0, .zero, .blank, .right, .stay⟩,
  ⟨6, .one, .blank, .stay, .left⟩,
  ⟨2, .zero, .zero, .left, .left⟩,
  ⟨1, .blank, .zero, .right, .stay⟩,
  ⟨4, .blank, .one, .left, .right⟩,
  ⟨3, .zero, .blank, .stay, .left⟩,
  ⟨0, .one, .zero, .stay, .stay⟩,
  ⟨1, .zero, .blank, .stay, .right⟩,
  ⟨3, .one, .zero, .right, .right⟩,
  ⟨1, .one, .blank, .left, .right⟩,
  ⟨1, .blank, .blank, .left, .left⟩,
  ⟨3, .zero, .one, .stay, .right⟩,
  ⟨1, .zero, .zero, .stay, .right⟩,
  ⟨3, .one, .zero, .stay, .left⟩,
  ⟨3, .one, .blank, .right, .left⟩,
  ⟨4, .one, .blank, .left, .right⟩,
  ⟨6, .blank, .zero, .stay, .left⟩,
  ⟨1, .zero, .zero, .right, .left⟩,
  ⟨2, .zero, .zero, .stay, .left⟩,
  ⟨6, .zero, .one, .stay, .stay⟩,
  ⟨0, .one, .blank, .left, .stay⟩,
  ⟨5, .one, .one, .left, .stay⟩,
  ⟨0, .blank, .zero, .left, .left⟩,
  ⟨4, .blank, .one, .right, .left⟩,
  ⟨6, .zero, .one, .left, .left⟩,
  ⟨1, .blank, .zero, .stay, .right⟩,
  ⟨5, .one, .zero, .stay, .left⟩,
  ⟨5, .one, .zero, .right, .stay⟩,
  ⟨2, .one, .one, .right, .stay⟩,
  ⟨6, .zero, .zero, .right, .left⟩,
  ⟨3, .one, .one, .left, .right⟩,
  ⟨3, .one, .blank, .right, .right⟩,
  ⟨1, .one, .one, .stay, .right⟩,
  ⟨0, .one, .blank, .stay, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
