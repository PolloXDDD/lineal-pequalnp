import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨4, .blank, .one, .stay, .left⟩,
  ⟨0, .blank, .blank, .stay, .stay⟩,
  ⟨0, .zero, .zero, .right, .right⟩,
  ⟨4, .zero, .one, .right, .stay⟩,
  ⟨4, .blank, .zero, .stay, .right⟩,
  ⟨3, .blank, .zero, .stay, .right⟩,
  ⟨4, .zero, .blank, .right, .left⟩,
  ⟨1, .one, .zero, .right, .stay⟩,
  ⟨1, .one, .blank, .left, .left⟩,
  ⟨3, .blank, .zero, .left, .stay⟩,
  ⟨1, .one, .blank, .right, .right⟩,
  ⟨5, .one, .one, .left, .right⟩,
  ⟨1, .one, .blank, .stay, .left⟩,
  ⟨0, .zero, .one, .right, .stay⟩,
  ⟨0, .zero, .blank, .left, .right⟩,
  ⟨0, .blank, .zero, .stay, .right⟩,
  ⟨1, .blank, .zero, .right, .right⟩,
  ⟨2, .zero, .blank, .right, .stay⟩,
  ⟨1, .zero, .blank, .left, .stay⟩,
  ⟨6, .one, .zero, .left, .left⟩,
  ⟨6, .one, .one, .right, .left⟩,
  ⟨3, .blank, .blank, .stay, .stay⟩,
  ⟨1, .zero, .zero, .right, .right⟩,
  ⟨2, .one, .blank, .left, .stay⟩,
  ⟨1, .one, .zero, .left, .right⟩,
  ⟨4, .blank, .zero, .right, .stay⟩,
  ⟨1, .zero, .blank, .right, .stay⟩,
  ⟨4, .one, .blank, .left, .right⟩,
  ⟨6, .one, .one, .right, .left⟩,
  ⟨0, .zero, .blank, .left, .left⟩,
  ⟨2, .zero, .blank, .stay, .right⟩,
  ⟨2, .blank, .zero, .stay, .right⟩,
  ⟨1, .one, .blank, .right, .left⟩,
  ⟨0, .zero, .one, .right, .stay⟩,
  ⟨1, .one, .one, .stay, .stay⟩,
  ⟨1, .zero, .one, .stay, .stay⟩,
  ⟨6, .zero, .one, .stay, .right⟩,
  ⟨2, .one, .zero, .left, .stay⟩,
  ⟨2, .zero, .one, .stay, .left⟩,
  ⟨0, .one, .zero, .right, .left⟩,
  ⟨2, .zero, .zero, .right, .stay⟩,
  ⟨6, .one, .blank, .stay, .right⟩,
  ⟨2, .one, .zero, .left, .right⟩,
  ⟨1, .blank, .blank, .right, .right⟩,
  ⟨2, .blank, .one, .left, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
