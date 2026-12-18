import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨5, .zero, .blank, .left, .stay⟩,
  ⟨1, .zero, .one, .stay, .left⟩,
  ⟨4, .one, .zero, .stay, .stay⟩,
  ⟨1, .blank, .zero, .right, .stay⟩,
  ⟨1, .zero, .blank, .right, .stay⟩,
  ⟨0, .one, .one, .right, .stay⟩,
  ⟨1, .blank, .zero, .left, .right⟩,
  ⟨3, .zero, .blank, .left, .stay⟩,
  ⟨2, .one, .zero, .right, .right⟩,
  ⟨5, .zero, .one, .stay, .left⟩,
  ⟨5, .one, .blank, .left, .left⟩,
  ⟨0, .one, .one, .left, .right⟩,
  ⟨5, .blank, .blank, .left, .left⟩,
  ⟨1, .zero, .blank, .stay, .stay⟩,
  ⟨4, .one, .zero, .stay, .left⟩,
  ⟨1, .blank, .zero, .stay, .right⟩,
  ⟨6, .zero, .one, .left, .stay⟩,
  ⟨1, .blank, .blank, .left, .stay⟩,
  ⟨3, .blank, .blank, .stay, .right⟩,
  ⟨3, .zero, .zero, .stay, .right⟩,
  ⟨1, .blank, .blank, .stay, .stay⟩,
  ⟨6, .one, .zero, .stay, .stay⟩,
  ⟨2, .zero, .blank, .stay, .left⟩,
  ⟨6, .blank, .one, .stay, .stay⟩,
  ⟨6, .blank, .zero, .left, .left⟩,
  ⟨3, .blank, .one, .right, .stay⟩,
  ⟨3, .zero, .zero, .left, .left⟩,
  ⟨4, .one, .zero, .left, .stay⟩,
  ⟨0, .zero, .one, .right, .stay⟩,
  ⟨0, .zero, .blank, .right, .stay⟩,
  ⟨0, .zero, .zero, .right, .left⟩,
  ⟨4, .one, .one, .stay, .left⟩,
  ⟨6, .blank, .one, .left, .stay⟩,
  ⟨1, .zero, .zero, .stay, .stay⟩,
  ⟨0, .zero, .blank, .right, .stay⟩,
  ⟨3, .zero, .one, .stay, .stay⟩,
  ⟨2, .blank, .one, .right, .left⟩,
  ⟨6, .blank, .one, .stay, .left⟩,
  ⟨6, .blank, .one, .left, .stay⟩,
  ⟨3, .zero, .blank, .stay, .stay⟩,
  ⟨2, .zero, .zero, .stay, .left⟩,
  ⟨5, .zero, .zero, .stay, .right⟩,
  ⟨4, .one, .one, .stay, .left⟩,
  ⟨2, .one, .blank, .left, .left⟩,
  ⟨6, .one, .zero, .stay, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
