import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨5, .one, .one, .stay, .right⟩,
  ⟨3, .zero, .one, .stay, .right⟩,
  ⟨3, .one, .one, .stay, .left⟩,
  ⟨5, .one, .zero, .left, .stay⟩,
  ⟨1, .one, .one, .stay, .right⟩,
  ⟨3, .one, .one, .right, .left⟩,
  ⟨3, .one, .one, .stay, .right⟩,
  ⟨2, .blank, .blank, .right, .left⟩,
  ⟨4, .blank, .one, .stay, .stay⟩,
  ⟨6, .zero, .blank, .right, .stay⟩,
  ⟨2, .zero, .zero, .left, .right⟩,
  ⟨1, .blank, .zero, .left, .left⟩,
  ⟨1, .zero, .one, .left, .left⟩,
  ⟨1, .zero, .zero, .stay, .right⟩,
  ⟨5, .one, .one, .left, .stay⟩,
  ⟨0, .blank, .one, .left, .right⟩,
  ⟨6, .blank, .one, .stay, .right⟩,
  ⟨6, .one, .one, .left, .left⟩,
  ⟨3, .one, .one, .right, .stay⟩,
  ⟨1, .zero, .zero, .stay, .left⟩,
  ⟨1, .blank, .zero, .stay, .left⟩,
  ⟨3, .blank, .blank, .left, .left⟩,
  ⟨4, .blank, .blank, .right, .left⟩,
  ⟨1, .blank, .blank, .stay, .right⟩,
  ⟨4, .zero, .one, .right, .right⟩,
  ⟨3, .blank, .one, .right, .stay⟩,
  ⟨4, .blank, .blank, .right, .stay⟩,
  ⟨6, .zero, .zero, .stay, .right⟩,
  ⟨1, .blank, .blank, .right, .left⟩,
  ⟨6, .blank, .zero, .stay, .stay⟩,
  ⟨4, .zero, .one, .left, .stay⟩,
  ⟨0, .zero, .blank, .stay, .stay⟩,
  ⟨6, .one, .zero, .left, .stay⟩,
  ⟨0, .zero, .zero, .right, .left⟩,
  ⟨5, .blank, .zero, .right, .right⟩,
  ⟨1, .blank, .blank, .stay, .stay⟩,
  ⟨0, .one, .zero, .stay, .right⟩,
  ⟨5, .one, .zero, .right, .stay⟩,
  ⟨5, .zero, .one, .right, .stay⟩,
  ⟨1, .zero, .one, .stay, .stay⟩,
  ⟨3, .one, .blank, .stay, .left⟩,
  ⟨0, .one, .blank, .stay, .stay⟩,
  ⟨4, .one, .zero, .left, .right⟩,
  ⟨4, .zero, .zero, .stay, .stay⟩,
  ⟨2, .one, .zero, .right, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
