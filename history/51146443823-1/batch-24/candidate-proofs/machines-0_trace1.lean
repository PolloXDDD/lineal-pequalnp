import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨5, .one, .one, .left, .left⟩,
  ⟨2, .one, .one, .stay, .right⟩,
  ⟨3, .blank, .zero, .stay, .stay⟩,
  ⟨1, .zero, .blank, .left, .right⟩,
  ⟨3, .zero, .blank, .right, .left⟩,
  ⟨6, .blank, .blank, .right, .right⟩,
  ⟨1, .one, .blank, .stay, .stay⟩,
  ⟨1, .one, .one, .right, .left⟩,
  ⟨2, .blank, .one, .stay, .left⟩,
  ⟨5, .blank, .blank, .right, .right⟩,
  ⟨0, .blank, .blank, .stay, .stay⟩,
  ⟨2, .zero, .zero, .stay, .left⟩,
  ⟨0, .zero, .one, .stay, .left⟩,
  ⟨6, .one, .one, .stay, .stay⟩,
  ⟨1, .one, .blank, .right, .stay⟩,
  ⟨6, .zero, .one, .left, .right⟩,
  ⟨1, .one, .blank, .left, .right⟩,
  ⟨0, .blank, .one, .stay, .left⟩,
  ⟨0, .one, .zero, .left, .left⟩,
  ⟨2, .one, .blank, .left, .left⟩,
  ⟨1, .zero, .zero, .stay, .stay⟩,
  ⟨4, .one, .blank, .stay, .right⟩,
  ⟨1, .blank, .zero, .right, .right⟩,
  ⟨4, .zero, .zero, .stay, .right⟩,
  ⟨0, .blank, .one, .right, .left⟩,
  ⟨0, .one, .zero, .left, .right⟩,
  ⟨4, .one, .blank, .stay, .left⟩,
  ⟨0, .blank, .one, .left, .stay⟩,
  ⟨1, .blank, .blank, .right, .left⟩,
  ⟨0, .blank, .blank, .left, .right⟩,
  ⟨3, .zero, .blank, .stay, .left⟩,
  ⟨4, .zero, .blank, .left, .stay⟩,
  ⟨5, .zero, .zero, .right, .stay⟩,
  ⟨6, .blank, .one, .right, .stay⟩,
  ⟨4, .one, .one, .stay, .left⟩,
  ⟨4, .blank, .blank, .left, .left⟩,
  ⟨0, .zero, .zero, .stay, .right⟩,
  ⟨2, .blank, .zero, .left, .stay⟩,
  ⟨6, .zero, .one, .left, .left⟩,
  ⟨4, .zero, .one, .right, .left⟩,
  ⟨5, .one, .one, .right, .left⟩,
  ⟨3, .one, .blank, .left, .stay⟩,
  ⟨0, .zero, .blank, .left, .stay⟩,
  ⟨2, .blank, .zero, .right, .right⟩,
  ⟨4, .blank, .blank, .left, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
