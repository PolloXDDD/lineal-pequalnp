import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨6, .blank, .blank, .right, .left⟩,
  ⟨2, .blank, .blank, .right, .stay⟩,
  ⟨1, .blank, .blank, .stay, .stay⟩,
  ⟨1, .blank, .blank, .left, .stay⟩,
  ⟨6, .blank, .blank, .right, .stay⟩,
  ⟨0, .blank, .blank, .stay, .left⟩,
  ⟨4, .blank, .one, .stay, .left⟩,
  ⟨2, .one, .one, .stay, .right⟩,
  ⟨2, .zero, .zero, .stay, .right⟩,
  ⟨0, .zero, .zero, .stay, .right⟩,
  ⟨6, .blank, .one, .right, .stay⟩,
  ⟨1, .one, .blank, .stay, .right⟩,
  ⟨4, .zero, .zero, .right, .left⟩,
  ⟨3, .one, .zero, .left, .right⟩,
  ⟨4, .one, .zero, .left, .stay⟩,
  ⟨5, .blank, .zero, .left, .stay⟩,
  ⟨0, .blank, .zero, .stay, .stay⟩,
  ⟨4, .blank, .blank, .stay, .stay⟩,
  ⟨0, .zero, .blank, .left, .left⟩,
  ⟨1, .blank, .one, .left, .stay⟩,
  ⟨2, .blank, .blank, .stay, .stay⟩,
  ⟨5, .one, .zero, .stay, .stay⟩,
  ⟨3, .zero, .zero, .left, .stay⟩,
  ⟨3, .one, .zero, .left, .right⟩,
  ⟨6, .blank, .zero, .left, .right⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨1, .zero, .blank, .left, .stay⟩,
  ⟨5, .zero, .zero, .right, .left⟩,
  ⟨0, .blank, .one, .left, .left⟩,
  ⟨6, .blank, .blank, .left, .stay⟩,
  ⟨1, .blank, .one, .right, .right⟩,
  ⟨3, .one, .zero, .stay, .left⟩,
  ⟨3, .blank, .one, .stay, .left⟩,
  ⟨6, .blank, .blank, .stay, .stay⟩,
  ⟨0, .zero, .one, .right, .stay⟩,
  ⟨1, .zero, .zero, .stay, .left⟩,
  ⟨5, .blank, .zero, .stay, .right⟩,
  ⟨5, .zero, .one, .stay, .right⟩,
  ⟨4, .blank, .zero, .stay, .stay⟩,
  ⟨2, .blank, .blank, .right, .stay⟩,
  ⟨4, .zero, .blank, .left, .left⟩,
  ⟨0, .blank, .blank, .right, .stay⟩,
  ⟨5, .zero, .one, .left, .stay⟩,
  ⟨5, .zero, .zero, .right, .left⟩,
  ⟨5, .zero, .one, .left, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
