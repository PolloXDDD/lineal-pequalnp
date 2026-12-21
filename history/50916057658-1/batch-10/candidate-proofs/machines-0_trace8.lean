import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨2, .blank, .blank, .right, .stay⟩,
  ⟨1, .one, .zero, .stay, .stay⟩,
  ⟨0, .zero, .one, .left, .right⟩,
  ⟨6, .zero, .zero, .stay, .left⟩,
  ⟨2, .one, .blank, .stay, .stay⟩,
  ⟨0, .blank, .blank, .right, .left⟩,
  ⟨1, .zero, .one, .right, .right⟩,
  ⟨4, .one, .zero, .right, .right⟩,
  ⟨0, .one, .blank, .right, .right⟩,
  ⟨4, .blank, .blank, .right, .right⟩,
  ⟨3, .one, .zero, .stay, .left⟩,
  ⟨4, .blank, .one, .right, .stay⟩,
  ⟨6, .blank, .one, .stay, .left⟩,
  ⟨1, .zero, .one, .left, .left⟩,
  ⟨0, .one, .blank, .left, .left⟩,
  ⟨3, .zero, .zero, .right, .left⟩,
  ⟨0, .blank, .zero, .left, .right⟩,
  ⟨0, .zero, .zero, .stay, .right⟩,
  ⟨6, .zero, .one, .left, .left⟩,
  ⟨4, .one, .zero, .stay, .left⟩,
  ⟨1, .zero, .zero, .left, .stay⟩,
  ⟨1, .blank, .one, .left, .left⟩,
  ⟨0, .one, .one, .left, .stay⟩,
  ⟨3, .zero, .one, .left, .stay⟩,
  ⟨1, .one, .blank, .stay, .right⟩,
  ⟨0, .zero, .blank, .right, .stay⟩,
  ⟨6, .blank, .zero, .stay, .left⟩,
  ⟨4, .zero, .zero, .right, .stay⟩,
  ⟨0, .one, .blank, .left, .left⟩,
  ⟨3, .one, .blank, .left, .stay⟩,
  ⟨1, .one, .blank, .stay, .right⟩,
  ⟨3, .blank, .blank, .left, .left⟩,
  ⟨6, .one, .one, .stay, .right⟩,
  ⟨0, .one, .blank, .right, .right⟩,
  ⟨5, .one, .zero, .stay, .right⟩,
  ⟨3, .blank, .zero, .left, .stay⟩,
  ⟨6, .one, .one, .right, .stay⟩,
  ⟨5, .zero, .blank, .right, .right⟩,
  ⟨0, .blank, .zero, .right, .left⟩,
  ⟨2, .blank, .zero, .right, .stay⟩,
  ⟨4, .one, .blank, .right, .right⟩,
  ⟨0, .zero, .blank, .stay, .stay⟩,
  ⟨1, .one, .zero, .stay, .left⟩,
  ⟨4, .blank, .blank, .left, .stay⟩,
  ⟨5, .blank, .zero, .stay, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
