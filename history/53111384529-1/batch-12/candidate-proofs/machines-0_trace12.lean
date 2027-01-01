import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨6, .blank, .blank, .right, .right⟩,
  ⟨0, .zero, .blank, .right, .stay⟩,
  ⟨3, .blank, .blank, .right, .right⟩,
  ⟨1, .zero, .blank, .stay, .stay⟩,
  ⟨4, .zero, .blank, .stay, .stay⟩,
  ⟨6, .blank, .blank, .right, .stay⟩,
  ⟨1, .one, .one, .right, .right⟩,
  ⟨2, .blank, .blank, .right, .stay⟩,
  ⟨6, .blank, .one, .right, .left⟩,
  ⟨1, .blank, .one, .stay, .stay⟩,
  ⟨0, .blank, .zero, .left, .stay⟩,
  ⟨2, .one, .one, .right, .left⟩,
  ⟨1, .blank, .zero, .right, .right⟩,
  ⟨1, .zero, .zero, .left, .left⟩,
  ⟨0, .one, .blank, .right, .right⟩,
  ⟨0, .blank, .blank, .left, .left⟩,
  ⟨5, .blank, .zero, .left, .stay⟩,
  ⟨4, .blank, .blank, .left, .right⟩,
  ⟨0, .blank, .zero, .left, .left⟩,
  ⟨0, .one, .zero, .right, .stay⟩,
  ⟨4, .blank, .blank, .stay, .left⟩,
  ⟨5, .one, .blank, .left, .right⟩,
  ⟨4, .zero, .one, .stay, .left⟩,
  ⟨6, .zero, .one, .left, .left⟩,
  ⟨4, .zero, .blank, .right, .right⟩,
  ⟨1, .one, .zero, .left, .right⟩,
  ⟨2, .blank, .blank, .left, .left⟩,
  ⟨5, .blank, .blank, .stay, .stay⟩,
  ⟨1, .blank, .blank, .right, .left⟩,
  ⟨2, .one, .zero, .left, .right⟩,
  ⟨6, .one, .blank, .left, .stay⟩,
  ⟨0, .zero, .blank, .left, .left⟩,
  ⟨2, .one, .zero, .right, .left⟩,
  ⟨5, .zero, .zero, .left, .stay⟩,
  ⟨3, .zero, .zero, .stay, .stay⟩,
  ⟨1, .blank, .blank, .left, .right⟩,
  ⟨4, .zero, .blank, .stay, .right⟩,
  ⟨4, .blank, .zero, .stay, .right⟩,
  ⟨3, .blank, .blank, .left, .right⟩,
  ⟨0, .zero, .blank, .right, .stay⟩,
  ⟨5, .zero, .blank, .stay, .stay⟩,
  ⟨5, .blank, .blank, .right, .right⟩,
  ⟨2, .blank, .one, .right, .left⟩,
  ⟨3, .zero, .zero, .left, .left⟩,
  ⟨4, .zero, .one, .left, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
