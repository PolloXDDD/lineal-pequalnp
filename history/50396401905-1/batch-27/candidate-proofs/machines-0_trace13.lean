import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨5, .blank, .blank, .left, .stay⟩,
  ⟨1, .one, .zero, .right, .stay⟩,
  ⟨2, .zero, .blank, .left, .stay⟩,
  ⟨1, .zero, .one, .left, .left⟩,
  ⟨6, .one, .zero, .right, .right⟩,
  ⟨0, .zero, .one, .left, .right⟩,
  ⟨3, .one, .blank, .left, .left⟩,
  ⟨6, .zero, .one, .right, .left⟩,
  ⟨0, .blank, .zero, .left, .left⟩,
  ⟨2, .blank, .one, .stay, .left⟩,
  ⟨2, .blank, .blank, .stay, .right⟩,
  ⟨6, .one, .zero, .left, .right⟩,
  ⟨5, .blank, .blank, .left, .stay⟩,
  ⟨2, .zero, .one, .stay, .left⟩,
  ⟨6, .one, .blank, .left, .stay⟩,
  ⟨6, .zero, .zero, .right, .stay⟩,
  ⟨2, .zero, .zero, .stay, .left⟩,
  ⟨5, .one, .blank, .right, .right⟩,
  ⟨2, .one, .one, .right, .stay⟩,
  ⟨4, .one, .blank, .left, .left⟩,
  ⟨1, .one, .blank, .left, .stay⟩,
  ⟨2, .one, .zero, .right, .right⟩,
  ⟨4, .one, .one, .stay, .left⟩,
  ⟨4, .blank, .blank, .left, .stay⟩,
  ⟨5, .zero, .blank, .stay, .right⟩,
  ⟨2, .blank, .blank, .stay, .right⟩,
  ⟨5, .blank, .one, .right, .left⟩,
  ⟨0, .zero, .blank, .right, .right⟩,
  ⟨6, .one, .one, .left, .stay⟩,
  ⟨6, .blank, .one, .right, .right⟩,
  ⟨6, .zero, .blank, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .stay⟩,
  ⟨1, .one, .blank, .right, .stay⟩,
  ⟨4, .zero, .one, .right, .right⟩,
  ⟨0, .zero, .one, .right, .left⟩,
  ⟨5, .one, .zero, .left, .left⟩,
  ⟨2, .one, .one, .left, .right⟩,
  ⟨5, .zero, .one, .stay, .left⟩,
  ⟨5, .zero, .zero, .right, .stay⟩,
  ⟨5, .blank, .zero, .left, .left⟩,
  ⟨4, .one, .one, .left, .left⟩,
  ⟨5, .zero, .zero, .stay, .left⟩,
  ⟨0, .blank, .blank, .stay, .stay⟩,
  ⟨0, .one, .one, .left, .right⟩,
  ⟨2, .zero, .zero, .left, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
