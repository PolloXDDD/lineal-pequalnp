import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨2, .zero, .blank, .stay, .left⟩,
  ⟨2, .zero, .one, .right, .right⟩,
  ⟨3, .one, .one, .left, .stay⟩,
  ⟨6, .zero, .one, .stay, .left⟩,
  ⟨2, .zero, .one, .left, .right⟩,
  ⟨2, .zero, .blank, .stay, .right⟩,
  ⟨3, .one, .zero, .stay, .stay⟩,
  ⟨1, .one, .one, .right, .stay⟩,
  ⟨3, .blank, .blank, .right, .left⟩,
  ⟨3, .blank, .one, .stay, .right⟩,
  ⟨5, .one, .zero, .stay, .right⟩,
  ⟨5, .zero, .one, .right, .right⟩,
  ⟨4, .zero, .zero, .stay, .stay⟩,
  ⟨3, .one, .one, .stay, .stay⟩,
  ⟨2, .zero, .blank, .stay, .left⟩,
  ⟨3, .blank, .zero, .left, .stay⟩,
  ⟨0, .blank, .blank, .stay, .stay⟩,
  ⟨5, .zero, .blank, .stay, .right⟩,
  ⟨2, .one, .blank, .stay, .right⟩,
  ⟨1, .blank, .one, .stay, .left⟩,
  ⟨0, .blank, .blank, .stay, .left⟩,
  ⟨3, .zero, .blank, .stay, .left⟩,
  ⟨5, .blank, .one, .stay, .right⟩,
  ⟨4, .blank, .zero, .right, .left⟩,
  ⟨1, .one, .blank, .right, .right⟩,
  ⟨2, .zero, .blank, .right, .right⟩,
  ⟨4, .blank, .blank, .stay, .right⟩,
  ⟨0, .blank, .blank, .left, .right⟩,
  ⟨0, .blank, .zero, .right, .right⟩,
  ⟨4, .one, .one, .right, .right⟩,
  ⟨5, .blank, .zero, .right, .stay⟩,
  ⟨0, .zero, .one, .left, .left⟩,
  ⟨0, .one, .blank, .left, .right⟩,
  ⟨4, .zero, .blank, .left, .left⟩,
  ⟨4, .blank, .zero, .left, .right⟩,
  ⟨1, .blank, .one, .left, .right⟩,
  ⟨6, .blank, .one, .right, .stay⟩,
  ⟨2, .one, .zero, .left, .right⟩,
  ⟨6, .zero, .blank, .stay, .right⟩,
  ⟨2, .blank, .blank, .right, .stay⟩,
  ⟨4, .one, .blank, .right, .stay⟩,
  ⟨6, .zero, .one, .left, .right⟩,
  ⟨2, .blank, .one, .right, .right⟩,
  ⟨5, .zero, .zero, .left, .right⟩,
  ⟨2, .zero, .blank, .right, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
