import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨0, .blank, .one, .left, .left⟩,
  ⟨4, .blank, .blank, .stay, .right⟩,
  ⟨2, .blank, .blank, .stay, .right⟩,
  ⟨5, .zero, .one, .left, .right⟩,
  ⟨4, .blank, .one, .left, .left⟩,
  ⟨0, .blank, .zero, .stay, .stay⟩,
  ⟨3, .blank, .zero, .right, .left⟩,
  ⟨1, .one, .zero, .left, .right⟩,
  ⟨1, .blank, .zero, .stay, .left⟩,
  ⟨6, .zero, .zero, .right, .left⟩,
  ⟨1, .zero, .blank, .stay, .right⟩,
  ⟨3, .blank, .blank, .right, .stay⟩,
  ⟨6, .one, .zero, .left, .stay⟩,
  ⟨6, .blank, .one, .stay, .right⟩,
  ⟨5, .blank, .one, .right, .left⟩,
  ⟨3, .zero, .zero, .left, .right⟩,
  ⟨0, .zero, .one, .left, .stay⟩,
  ⟨4, .zero, .blank, .stay, .stay⟩,
  ⟨6, .blank, .blank, .stay, .right⟩,
  ⟨5, .one, .blank, .stay, .left⟩,
  ⟨4, .zero, .one, .right, .right⟩,
  ⟨5, .zero, .blank, .left, .left⟩,
  ⟨5, .zero, .one, .right, .left⟩,
  ⟨1, .one, .blank, .left, .left⟩,
  ⟨5, .one, .blank, .left, .right⟩,
  ⟨5, .blank, .one, .left, .stay⟩,
  ⟨3, .blank, .one, .stay, .left⟩,
  ⟨4, .zero, .zero, .left, .right⟩,
  ⟨2, .zero, .one, .stay, .stay⟩,
  ⟨3, .zero, .blank, .stay, .left⟩,
  ⟨2, .one, .zero, .left, .stay⟩,
  ⟨0, .zero, .zero, .right, .left⟩,
  ⟨3, .one, .blank, .stay, .left⟩,
  ⟨0, .one, .one, .left, .stay⟩,
  ⟨0, .one, .zero, .right, .left⟩,
  ⟨2, .one, .one, .stay, .stay⟩,
  ⟨2, .blank, .one, .right, .right⟩,
  ⟨1, .blank, .blank, .left, .stay⟩,
  ⟨5, .blank, .zero, .left, .right⟩,
  ⟨5, .blank, .blank, .stay, .left⟩,
  ⟨5, .zero, .one, .left, .right⟩,
  ⟨2, .one, .one, .left, .right⟩,
  ⟨2, .blank, .zero, .right, .stay⟩,
  ⟨6, .blank, .one, .right, .stay⟩,
  ⟨4, .blank, .one, .right, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
