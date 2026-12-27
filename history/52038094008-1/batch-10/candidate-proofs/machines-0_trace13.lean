import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨4, .blank, .zero, .left, .stay⟩,
  ⟨2, .zero, .one, .left, .stay⟩,
  ⟨0, .one, .zero, .left, .right⟩,
  ⟨0, .blank, .blank, .stay, .stay⟩,
  ⟨1, .one, .zero, .stay, .right⟩,
  ⟨6, .one, .zero, .right, .right⟩,
  ⟨0, .zero, .one, .stay, .left⟩,
  ⟨2, .blank, .zero, .right, .left⟩,
  ⟨3, .zero, .zero, .left, .stay⟩,
  ⟨2, .blank, .zero, .left, .stay⟩,
  ⟨1, .one, .zero, .stay, .left⟩,
  ⟨0, .one, .blank, .right, .right⟩,
  ⟨1, .blank, .blank, .left, .right⟩,
  ⟨3, .blank, .blank, .left, .stay⟩,
  ⟨4, .blank, .one, .stay, .right⟩,
  ⟨3, .blank, .zero, .stay, .left⟩,
  ⟨2, .zero, .zero, .stay, .right⟩,
  ⟨1, .zero, .one, .left, .left⟩,
  ⟨1, .blank, .blank, .right, .left⟩,
  ⟨0, .blank, .blank, .right, .stay⟩,
  ⟨1, .one, .one, .left, .stay⟩,
  ⟨4, .zero, .blank, .left, .right⟩,
  ⟨5, .zero, .blank, .left, .stay⟩,
  ⟨4, .zero, .one, .left, .left⟩,
  ⟨2, .blank, .zero, .left, .right⟩,
  ⟨1, .zero, .zero, .stay, .right⟩,
  ⟨4, .zero, .zero, .right, .stay⟩,
  ⟨1, .zero, .blank, .stay, .stay⟩,
  ⟨0, .blank, .one, .right, .stay⟩,
  ⟨6, .blank, .zero, .left, .left⟩,
  ⟨3, .blank, .one, .stay, .right⟩,
  ⟨2, .one, .blank, .stay, .right⟩,
  ⟨2, .one, .one, .stay, .left⟩,
  ⟨5, .zero, .zero, .left, .right⟩,
  ⟨1, .one, .one, .right, .left⟩,
  ⟨1, .zero, .blank, .right, .left⟩,
  ⟨1, .one, .zero, .left, .stay⟩,
  ⟨4, .one, .blank, .left, .right⟩,
  ⟨0, .one, .one, .stay, .left⟩,
  ⟨3, .one, .zero, .stay, .stay⟩,
  ⟨3, .one, .one, .left, .left⟩,
  ⟨3, .blank, .one, .right, .right⟩,
  ⟨0, .one, .one, .left, .left⟩,
  ⟨6, .zero, .zero, .stay, .left⟩,
  ⟨6, .one, .blank, .right, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
