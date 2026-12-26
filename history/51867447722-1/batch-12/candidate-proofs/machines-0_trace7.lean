import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨4, .zero, .one, .stay, .right⟩,
  ⟨0, .blank, .one, .right, .stay⟩,
  ⟨4, .blank, .one, .left, .stay⟩,
  ⟨5, .blank, .one, .left, .stay⟩,
  ⟨6, .blank, .blank, .left, .stay⟩,
  ⟨2, .one, .blank, .left, .stay⟩,
  ⟨1, .one, .blank, .left, .left⟩,
  ⟨5, .blank, .one, .right, .stay⟩,
  ⟨3, .zero, .one, .stay, .left⟩,
  ⟨2, .one, .blank, .stay, .right⟩,
  ⟨0, .one, .one, .right, .stay⟩,
  ⟨5, .zero, .blank, .right, .left⟩,
  ⟨2, .zero, .zero, .right, .stay⟩,
  ⟨0, .blank, .blank, .right, .left⟩,
  ⟨0, .blank, .blank, .stay, .stay⟩,
  ⟨5, .one, .one, .stay, .left⟩,
  ⟨4, .blank, .blank, .left, .left⟩,
  ⟨1, .zero, .zero, .right, .left⟩,
  ⟨3, .one, .blank, .stay, .left⟩,
  ⟨5, .zero, .blank, .stay, .stay⟩,
  ⟨2, .zero, .zero, .stay, .stay⟩,
  ⟨6, .blank, .zero, .left, .right⟩,
  ⟨6, .one, .one, .right, .stay⟩,
  ⟨0, .blank, .one, .right, .stay⟩,
  ⟨6, .one, .one, .left, .right⟩,
  ⟨5, .zero, .zero, .stay, .stay⟩,
  ⟨0, .blank, .one, .left, .stay⟩,
  ⟨5, .one, .zero, .right, .right⟩,
  ⟨4, .blank, .zero, .right, .stay⟩,
  ⟨0, .zero, .one, .left, .right⟩,
  ⟨4, .zero, .zero, .stay, .left⟩,
  ⟨3, .zero, .blank, .right, .left⟩,
  ⟨0, .blank, .blank, .right, .right⟩,
  ⟨5, .zero, .one, .stay, .right⟩,
  ⟨2, .zero, .one, .left, .left⟩,
  ⟨6, .one, .blank, .right, .right⟩,
  ⟨0, .blank, .blank, .stay, .stay⟩,
  ⟨2, .one, .blank, .left, .stay⟩,
  ⟨4, .zero, .zero, .right, .right⟩,
  ⟨0, .zero, .zero, .left, .right⟩,
  ⟨3, .blank, .one, .stay, .stay⟩,
  ⟨1, .one, .zero, .stay, .stay⟩,
  ⟨1, .zero, .one, .left, .left⟩,
  ⟨3, .blank, .one, .right, .right⟩,
  ⟨2, .blank, .blank, .left, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
