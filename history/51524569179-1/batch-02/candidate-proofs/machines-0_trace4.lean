import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨4, .blank, .one, .left, .stay⟩,
  ⟨4, .blank, .one, .left, .right⟩,
  ⟨0, .blank, .zero, .stay, .right⟩,
  ⟨6, .zero, .zero, .right, .left⟩,
  ⟨5, .one, .blank, .right, .right⟩,
  ⟨2, .blank, .blank, .stay, .left⟩,
  ⟨5, .zero, .one, .stay, .stay⟩,
  ⟨5, .zero, .zero, .stay, .right⟩,
  ⟨0, .blank, .blank, .stay, .stay⟩,
  ⟨5, .zero, .zero, .right, .stay⟩,
  ⟨2, .blank, .blank, .left, .left⟩,
  ⟨5, .one, .zero, .left, .right⟩,
  ⟨6, .one, .blank, .stay, .left⟩,
  ⟨0, .blank, .blank, .left, .stay⟩,
  ⟨2, .zero, .one, .right, .left⟩,
  ⟨0, .zero, .zero, .stay, .left⟩,
  ⟨4, .blank, .zero, .left, .right⟩,
  ⟨3, .blank, .one, .right, .left⟩,
  ⟨1, .zero, .zero, .right, .right⟩,
  ⟨0, .one, .blank, .right, .stay⟩,
  ⟨3, .zero, .one, .stay, .right⟩,
  ⟨1, .one, .one, .left, .left⟩,
  ⟨0, .zero, .blank, .stay, .left⟩,
  ⟨5, .blank, .one, .stay, .right⟩,
  ⟨0, .one, .zero, .stay, .right⟩,
  ⟨4, .zero, .blank, .stay, .left⟩,
  ⟨0, .zero, .blank, .left, .left⟩,
  ⟨1, .one, .one, .stay, .left⟩,
  ⟨4, .zero, .one, .stay, .left⟩,
  ⟨2, .zero, .one, .right, .left⟩,
  ⟨3, .blank, .blank, .left, .stay⟩,
  ⟨6, .zero, .zero, .stay, .stay⟩,
  ⟨2, .one, .zero, .stay, .right⟩,
  ⟨6, .blank, .blank, .left, .left⟩,
  ⟨5, .blank, .zero, .right, .left⟩,
  ⟨2, .blank, .blank, .right, .left⟩,
  ⟨5, .blank, .one, .left, .right⟩,
  ⟨6, .zero, .blank, .left, .right⟩,
  ⟨1, .one, .one, .stay, .right⟩,
  ⟨2, .zero, .zero, .right, .right⟩,
  ⟨2, .zero, .zero, .stay, .stay⟩,
  ⟨4, .one, .zero, .stay, .stay⟩,
  ⟨6, .blank, .zero, .right, .left⟩,
  ⟨2, .one, .zero, .stay, .stay⟩,
  ⟨1, .blank, .one, .left, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
