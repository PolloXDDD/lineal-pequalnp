import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨2, .one, .zero, .right, .stay⟩,
  ⟨3, .zero, .one, .stay, .left⟩,
  ⟨1, .blank, .one, .stay, .left⟩,
  ⟨6, .blank, .blank, .left, .right⟩,
  ⟨5, .one, .zero, .left, .stay⟩,
  ⟨3, .blank, .one, .right, .stay⟩,
  ⟨5, .one, .one, .left, .left⟩,
  ⟨0, .blank, .zero, .left, .left⟩,
  ⟨4, .one, .one, .left, .right⟩,
  ⟨5, .zero, .blank, .right, .stay⟩,
  ⟨3, .zero, .zero, .right, .stay⟩,
  ⟨5, .zero, .zero, .left, .stay⟩,
  ⟨1, .zero, .blank, .stay, .left⟩,
  ⟨3, .one, .blank, .stay, .left⟩,
  ⟨0, .blank, .zero, .stay, .left⟩,
  ⟨3, .blank, .one, .right, .left⟩,
  ⟨2, .one, .blank, .right, .stay⟩,
  ⟨4, .one, .zero, .right, .left⟩,
  ⟨1, .zero, .one, .stay, .left⟩,
  ⟨1, .zero, .zero, .right, .right⟩,
  ⟨4, .one, .zero, .left, .stay⟩,
  ⟨3, .blank, .blank, .stay, .stay⟩,
  ⟨6, .one, .one, .right, .left⟩,
  ⟨3, .blank, .one, .right, .left⟩,
  ⟨4, .one, .blank, .left, .stay⟩,
  ⟨2, .blank, .blank, .right, .stay⟩,
  ⟨5, .blank, .one, .stay, .right⟩,
  ⟨2, .blank, .zero, .stay, .right⟩,
  ⟨6, .zero, .zero, .stay, .stay⟩,
  ⟨5, .one, .blank, .right, .left⟩,
  ⟨4, .blank, .blank, .left, .stay⟩,
  ⟨5, .blank, .one, .stay, .right⟩,
  ⟨4, .blank, .zero, .right, .left⟩,
  ⟨1, .one, .one, .right, .left⟩,
  ⟨2, .blank, .one, .right, .right⟩,
  ⟨5, .one, .one, .left, .left⟩,
  ⟨1, .blank, .one, .right, .left⟩,
  ⟨5, .zero, .one, .right, .left⟩,
  ⟨1, .blank, .blank, .right, .left⟩,
  ⟨5, .zero, .zero, .left, .left⟩,
  ⟨6, .blank, .blank, .stay, .right⟩,
  ⟨1, .blank, .zero, .right, .left⟩,
  ⟨2, .zero, .zero, .right, .stay⟩,
  ⟨5, .blank, .one, .stay, .stay⟩,
  ⟨3, .blank, .blank, .stay, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
