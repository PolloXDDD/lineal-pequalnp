import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨4, .zero, .zero, .left, .left⟩,
  ⟨6, .blank, .blank, .stay, .right⟩,
  ⟨1, .zero, .zero, .left, .right⟩,
  ⟨1, .zero, .zero, .right, .left⟩,
  ⟨2, .blank, .one, .left, .left⟩,
  ⟨5, .zero, .one, .stay, .stay⟩,
  ⟨1, .blank, .zero, .stay, .left⟩,
  ⟨1, .zero, .zero, .left, .right⟩,
  ⟨4, .one, .blank, .right, .left⟩,
  ⟨2, .one, .one, .left, .stay⟩,
  ⟨0, .blank, .one, .stay, .left⟩,
  ⟨5, .blank, .blank, .left, .left⟩,
  ⟨2, .one, .blank, .right, .left⟩,
  ⟨3, .zero, .zero, .right, .stay⟩,
  ⟨1, .one, .zero, .left, .stay⟩,
  ⟨2, .blank, .one, .right, .right⟩,
  ⟨2, .zero, .one, .left, .stay⟩,
  ⟨2, .zero, .blank, .left, .stay⟩,
  ⟨5, .blank, .one, .right, .left⟩,
  ⟨4, .blank, .zero, .left, .right⟩,
  ⟨3, .blank, .one, .left, .right⟩,
  ⟨0, .one, .blank, .stay, .right⟩,
  ⟨4, .zero, .one, .right, .right⟩,
  ⟨3, .one, .one, .right, .right⟩,
  ⟨5, .one, .blank, .left, .left⟩,
  ⟨5, .zero, .one, .stay, .stay⟩,
  ⟨2, .zero, .one, .left, .right⟩,
  ⟨5, .zero, .zero, .right, .stay⟩,
  ⟨4, .one, .one, .right, .right⟩,
  ⟨1, .blank, .zero, .right, .left⟩,
  ⟨0, .one, .zero, .right, .stay⟩,
  ⟨0, .one, .blank, .right, .stay⟩,
  ⟨4, .zero, .blank, .stay, .stay⟩,
  ⟨3, .one, .one, .left, .stay⟩,
  ⟨1, .one, .one, .left, .stay⟩,
  ⟨6, .blank, .blank, .stay, .right⟩,
  ⟨2, .blank, .zero, .right, .right⟩,
  ⟨0, .zero, .one, .stay, .stay⟩,
  ⟨0, .blank, .one, .left, .right⟩,
  ⟨6, .zero, .blank, .stay, .stay⟩,
  ⟨5, .one, .one, .right, .stay⟩,
  ⟨4, .one, .blank, .left, .stay⟩,
  ⟨1, .blank, .blank, .left, .stay⟩,
  ⟨6, .zero, .zero, .left, .left⟩,
  ⟨3, .blank, .one, .right, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
