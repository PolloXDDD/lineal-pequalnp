import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨5, .zero, .zero, .right, .left⟩,
  ⟨2, .blank, .one, .right, .left⟩,
  ⟨5, .zero, .blank, .right, .right⟩,
  ⟨6, .zero, .zero, .left, .left⟩,
  ⟨2, .zero, .zero, .left, .right⟩,
  ⟨5, .blank, .one, .stay, .right⟩,
  ⟨3, .zero, .blank, .right, .stay⟩,
  ⟨0, .blank, .blank, .left, .left⟩,
  ⟨4, .blank, .blank, .right, .left⟩,
  ⟨1, .one, .one, .stay, .stay⟩,
  ⟨1, .zero, .one, .right, .stay⟩,
  ⟨1, .one, .zero, .left, .right⟩,
  ⟨1, .one, .one, .right, .left⟩,
  ⟨0, .one, .one, .stay, .right⟩,
  ⟨6, .one, .one, .left, .left⟩,
  ⟨6, .one, .blank, .right, .stay⟩,
  ⟨5, .one, .blank, .left, .left⟩,
  ⟨4, .blank, .one, .stay, .left⟩,
  ⟨2, .blank, .zero, .stay, .stay⟩,
  ⟨1, .one, .blank, .stay, .left⟩,
  ⟨3, .one, .one, .right, .left⟩,
  ⟨2, .blank, .one, .stay, .right⟩,
  ⟨1, .zero, .zero, .stay, .stay⟩,
  ⟨2, .blank, .one, .stay, .right⟩,
  ⟨0, .zero, .blank, .right, .stay⟩,
  ⟨2, .one, .blank, .stay, .stay⟩,
  ⟨6, .one, .zero, .right, .stay⟩,
  ⟨4, .zero, .zero, .left, .stay⟩,
  ⟨5, .zero, .one, .stay, .left⟩,
  ⟨1, .one, .zero, .right, .left⟩,
  ⟨4, .blank, .zero, .right, .left⟩,
  ⟨1, .one, .zero, .right, .right⟩,
  ⟨6, .zero, .zero, .left, .right⟩,
  ⟨5, .zero, .zero, .left, .stay⟩,
  ⟨2, .one, .blank, .right, .right⟩,
  ⟨2, .one, .one, .stay, .left⟩,
  ⟨4, .zero, .blank, .left, .stay⟩,
  ⟨6, .blank, .blank, .right, .left⟩,
  ⟨0, .one, .zero, .left, .right⟩,
  ⟨3, .one, .blank, .right, .right⟩,
  ⟨0, .blank, .blank, .stay, .stay⟩,
  ⟨4, .one, .zero, .stay, .left⟩,
  ⟨1, .blank, .zero, .right, .stay⟩,
  ⟨0, .blank, .one, .stay, .left⟩,
  ⟨2, .zero, .one, .left, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
