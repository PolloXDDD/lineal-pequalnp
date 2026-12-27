import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨1, .zero, .blank, .right, .right⟩,
  ⟨5, .blank, .one, .right, .left⟩,
  ⟨1, .one, .one, .right, .stay⟩,
  ⟨4, .one, .blank, .right, .stay⟩,
  ⟨0, .blank, .blank, .left, .right⟩,
  ⟨6, .zero, .zero, .right, .right⟩,
  ⟨0, .blank, .one, .left, .stay⟩,
  ⟨4, .blank, .one, .right, .right⟩,
  ⟨5, .zero, .one, .stay, .stay⟩,
  ⟨5, .zero, .one, .left, .right⟩,
  ⟨4, .one, .one, .left, .left⟩,
  ⟨3, .one, .one, .right, .left⟩,
  ⟨2, .zero, .zero, .stay, .right⟩,
  ⟨1, .blank, .zero, .right, .stay⟩,
  ⟨6, .zero, .one, .stay, .left⟩,
  ⟨3, .zero, .blank, .left, .right⟩,
  ⟨3, .one, .zero, .left, .left⟩,
  ⟨1, .zero, .zero, .left, .right⟩,
  ⟨5, .one, .zero, .right, .left⟩,
  ⟨4, .zero, .blank, .right, .left⟩,
  ⟨5, .blank, .one, .left, .left⟩,
  ⟨5, .zero, .zero, .right, .right⟩,
  ⟨0, .blank, .one, .stay, .right⟩,
  ⟨1, .zero, .zero, .left, .stay⟩,
  ⟨6, .one, .zero, .stay, .stay⟩,
  ⟨2, .zero, .zero, .stay, .left⟩,
  ⟨0, .blank, .blank, .right, .right⟩,
  ⟨4, .zero, .blank, .right, .stay⟩,
  ⟨3, .blank, .zero, .right, .right⟩,
  ⟨5, .one, .one, .right, .stay⟩,
  ⟨1, .zero, .zero, .right, .left⟩,
  ⟨1, .blank, .blank, .right, .stay⟩,
  ⟨1, .one, .blank, .right, .right⟩,
  ⟨2, .one, .zero, .right, .left⟩,
  ⟨3, .blank, .blank, .left, .right⟩,
  ⟨4, .one, .blank, .stay, .left⟩,
  ⟨4, .blank, .zero, .left, .stay⟩,
  ⟨2, .one, .one, .stay, .right⟩,
  ⟨0, .blank, .zero, .right, .left⟩,
  ⟨3, .zero, .blank, .left, .stay⟩,
  ⟨1, .blank, .zero, .right, .stay⟩,
  ⟨4, .zero, .blank, .left, .stay⟩,
  ⟨4, .zero, .one, .left, .left⟩,
  ⟨4, .blank, .zero, .right, .right⟩,
  ⟨0, .blank, .zero, .left, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
