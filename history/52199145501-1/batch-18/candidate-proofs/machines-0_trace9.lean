import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨1, .zero, .blank, .stay, .stay⟩,
  ⟨1, .blank, .blank, .left, .left⟩,
  ⟨6, .zero, .zero, .left, .stay⟩,
  ⟨6, .blank, .one, .left, .right⟩,
  ⟨0, .one, .blank, .left, .left⟩,
  ⟨0, .zero, .blank, .left, .right⟩,
  ⟨3, .one, .one, .stay, .left⟩,
  ⟨6, .zero, .zero, .right, .right⟩,
  ⟨2, .zero, .blank, .right, .left⟩,
  ⟨1, .one, .zero, .right, .left⟩,
  ⟨2, .zero, .zero, .stay, .stay⟩,
  ⟨4, .one, .zero, .stay, .right⟩,
  ⟨0, .zero, .one, .left, .left⟩,
  ⟨1, .blank, .one, .right, .stay⟩,
  ⟨1, .one, .zero, .left, .right⟩,
  ⟨3, .one, .zero, .right, .right⟩,
  ⟨3, .one, .one, .right, .stay⟩,
  ⟨4, .zero, .zero, .right, .left⟩,
  ⟨6, .one, .blank, .right, .stay⟩,
  ⟨1, .blank, .blank, .stay, .stay⟩,
  ⟨4, .zero, .blank, .right, .stay⟩,
  ⟨5, .zero, .zero, .right, .left⟩,
  ⟨6, .blank, .one, .stay, .stay⟩,
  ⟨0, .zero, .one, .left, .left⟩,
  ⟨3, .blank, .one, .stay, .right⟩,
  ⟨2, .one, .one, .right, .right⟩,
  ⟨5, .zero, .zero, .stay, .stay⟩,
  ⟨2, .zero, .blank, .stay, .right⟩,
  ⟨4, .blank, .one, .right, .right⟩,
  ⟨0, .zero, .one, .right, .right⟩,
  ⟨5, .zero, .zero, .right, .left⟩,
  ⟨3, .blank, .blank, .stay, .left⟩,
  ⟨2, .zero, .zero, .stay, .right⟩,
  ⟨0, .blank, .one, .right, .right⟩,
  ⟨1, .blank, .blank, .right, .left⟩,
  ⟨4, .one, .blank, .left, .stay⟩,
  ⟨5, .blank, .one, .right, .stay⟩,
  ⟨1, .one, .blank, .left, .stay⟩,
  ⟨3, .one, .one, .stay, .left⟩,
  ⟨6, .zero, .one, .left, .left⟩,
  ⟨2, .one, .one, .stay, .left⟩,
  ⟨4, .zero, .blank, .left, .left⟩,
  ⟨2, .blank, .blank, .right, .right⟩,
  ⟨1, .blank, .zero, .left, .left⟩,
  ⟨5, .blank, .one, .stay, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
