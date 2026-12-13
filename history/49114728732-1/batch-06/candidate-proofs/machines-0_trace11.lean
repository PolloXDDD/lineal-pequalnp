import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨1, .zero, .blank, .right, .left⟩,
  ⟨5, .zero, .blank, .right, .stay⟩,
  ⟨6, .zero, .zero, .right, .stay⟩,
  ⟨0, .one, .blank, .right, .right⟩,
  ⟨6, .blank, .zero, .left, .stay⟩,
  ⟨3, .blank, .blank, .left, .left⟩,
  ⟨1, .zero, .one, .left, .right⟩,
  ⟨4, .one, .one, .right, .stay⟩,
  ⟨2, .zero, .blank, .right, .left⟩,
  ⟨0, .blank, .zero, .stay, .left⟩,
  ⟨0, .zero, .zero, .stay, .left⟩,
  ⟨5, .blank, .zero, .stay, .left⟩,
  ⟨1, .one, .zero, .right, .stay⟩,
  ⟨0, .zero, .zero, .left, .stay⟩,
  ⟨1, .zero, .blank, .left, .right⟩,
  ⟨6, .blank, .blank, .right, .stay⟩,
  ⟨6, .blank, .zero, .right, .stay⟩,
  ⟨4, .zero, .blank, .stay, .left⟩,
  ⟨0, .blank, .zero, .right, .right⟩,
  ⟨5, .blank, .zero, .left, .right⟩,
  ⟨5, .zero, .one, .stay, .stay⟩,
  ⟨3, .zero, .blank, .right, .stay⟩,
  ⟨6, .blank, .blank, .stay, .left⟩,
  ⟨1, .blank, .one, .right, .stay⟩,
  ⟨2, .one, .zero, .left, .stay⟩,
  ⟨0, .one, .zero, .right, .stay⟩,
  ⟨6, .one, .blank, .left, .stay⟩,
  ⟨1, .one, .blank, .left, .left⟩,
  ⟨0, .zero, .one, .stay, .left⟩,
  ⟨4, .zero, .one, .right, .left⟩,
  ⟨3, .blank, .zero, .left, .left⟩,
  ⟨4, .one, .zero, .left, .stay⟩,
  ⟨3, .zero, .zero, .stay, .stay⟩,
  ⟨5, .one, .one, .right, .stay⟩,
  ⟨0, .zero, .blank, .left, .right⟩,
  ⟨2, .blank, .one, .stay, .left⟩,
  ⟨5, .one, .zero, .left, .stay⟩,
  ⟨2, .zero, .zero, .left, .right⟩,
  ⟨1, .zero, .zero, .right, .left⟩,
  ⟨0, .blank, .zero, .right, .stay⟩,
  ⟨0, .zero, .one, .left, .right⟩,
  ⟨3, .zero, .one, .stay, .right⟩,
  ⟨4, .one, .zero, .stay, .left⟩,
  ⟨5, .one, .zero, .stay, .left⟩,
  ⟨0, .zero, .one, .right, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
