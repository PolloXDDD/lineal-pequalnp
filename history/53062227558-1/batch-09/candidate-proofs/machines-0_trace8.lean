import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨4, .zero, .zero, .right, .right⟩,
  ⟨3, .one, .one, .right, .stay⟩,
  ⟨0, .one, .blank, .stay, .left⟩,
  ⟨6, .blank, .one, .right, .left⟩,
  ⟨3, .one, .one, .left, .right⟩,
  ⟨5, .zero, .one, .right, .right⟩,
  ⟨5, .blank, .one, .right, .stay⟩,
  ⟨0, .one, .one, .stay, .left⟩,
  ⟨3, .blank, .blank, .right, .stay⟩,
  ⟨0, .one, .zero, .left, .left⟩,
  ⟨4, .zero, .blank, .stay, .left⟩,
  ⟨5, .one, .zero, .right, .right⟩,
  ⟨4, .one, .blank, .right, .stay⟩,
  ⟨2, .one, .one, .left, .left⟩,
  ⟨2, .one, .blank, .right, .left⟩,
  ⟨6, .blank, .blank, .left, .stay⟩,
  ⟨5, .zero, .one, .left, .left⟩,
  ⟨0, .blank, .zero, .right, .stay⟩,
  ⟨1, .zero, .blank, .right, .left⟩,
  ⟨4, .one, .one, .right, .left⟩,
  ⟨3, .one, .zero, .left, .right⟩,
  ⟨3, .blank, .zero, .right, .right⟩,
  ⟨4, .blank, .zero, .stay, .stay⟩,
  ⟨0, .blank, .blank, .stay, .left⟩,
  ⟨1, .one, .blank, .left, .stay⟩,
  ⟨3, .one, .one, .stay, .left⟩,
  ⟨5, .zero, .zero, .stay, .right⟩,
  ⟨3, .zero, .blank, .stay, .stay⟩,
  ⟨3, .one, .blank, .right, .right⟩,
  ⟨1, .blank, .blank, .stay, .left⟩,
  ⟨2, .blank, .one, .left, .stay⟩,
  ⟨0, .one, .blank, .right, .right⟩,
  ⟨0, .zero, .one, .right, .left⟩,
  ⟨2, .one, .one, .left, .left⟩,
  ⟨2, .blank, .one, .stay, .right⟩,
  ⟨4, .one, .one, .stay, .right⟩,
  ⟨4, .zero, .zero, .right, .left⟩,
  ⟨0, .blank, .one, .left, .stay⟩,
  ⟨6, .zero, .blank, .stay, .stay⟩,
  ⟨1, .zero, .one, .stay, .right⟩,
  ⟨0, .one, .blank, .left, .right⟩,
  ⟨2, .blank, .one, .stay, .left⟩,
  ⟨0, .zero, .blank, .stay, .right⟩,
  ⟨2, .blank, .zero, .left, .stay⟩,
  ⟨6, .zero, .zero, .right, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
