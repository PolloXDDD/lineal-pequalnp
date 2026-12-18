import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨1, .blank, .one, .left, .right⟩,
  ⟨3, .zero, .zero, .left, .stay⟩,
  ⟨6, .one, .zero, .left, .left⟩,
  ⟨0, .blank, .one, .stay, .stay⟩,
  ⟨3, .zero, .zero, .right, .stay⟩,
  ⟨2, .one, .zero, .left, .right⟩,
  ⟨6, .zero, .blank, .right, .right⟩,
  ⟨3, .zero, .one, .stay, .stay⟩,
  ⟨3, .blank, .zero, .right, .left⟩,
  ⟨0, .blank, .zero, .right, .stay⟩,
  ⟨6, .one, .blank, .right, .right⟩,
  ⟨2, .zero, .one, .left, .left⟩,
  ⟨4, .one, .zero, .right, .stay⟩,
  ⟨4, .zero, .one, .right, .stay⟩,
  ⟨3, .blank, .blank, .stay, .left⟩,
  ⟨1, .one, .blank, .left, .left⟩,
  ⟨6, .one, .blank, .left, .right⟩,
  ⟨4, .zero, .zero, .left, .right⟩,
  ⟨2, .one, .one, .right, .right⟩,
  ⟨5, .one, .blank, .left, .stay⟩,
  ⟨1, .one, .zero, .stay, .stay⟩,
  ⟨4, .one, .blank, .stay, .stay⟩,
  ⟨4, .one, .zero, .left, .left⟩,
  ⟨3, .zero, .blank, .stay, .left⟩,
  ⟨5, .one, .zero, .stay, .stay⟩,
  ⟨4, .one, .blank, .right, .right⟩,
  ⟨1, .one, .blank, .right, .stay⟩,
  ⟨6, .one, .blank, .right, .left⟩,
  ⟨0, .zero, .zero, .stay, .left⟩,
  ⟨1, .one, .zero, .stay, .left⟩,
  ⟨0, .blank, .one, .right, .stay⟩,
  ⟨1, .one, .zero, .stay, .right⟩,
  ⟨3, .zero, .blank, .left, .left⟩,
  ⟨3, .blank, .zero, .right, .right⟩,
  ⟨0, .zero, .zero, .left, .stay⟩,
  ⟨4, .blank, .one, .left, .stay⟩,
  ⟨4, .blank, .blank, .right, .left⟩,
  ⟨0, .zero, .zero, .stay, .left⟩,
  ⟨2, .zero, .one, .left, .right⟩,
  ⟨0, .blank, .blank, .stay, .right⟩,
  ⟨3, .one, .one, .right, .stay⟩,
  ⟨5, .blank, .one, .stay, .left⟩,
  ⟨4, .one, .blank, .right, .right⟩,
  ⟨6, .blank, .blank, .left, .left⟩,
  ⟨1, .one, .zero, .stay, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
