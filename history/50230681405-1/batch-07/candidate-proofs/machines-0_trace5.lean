import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨3, .zero, .blank, .right, .right⟩,
  ⟨3, .one, .one, .left, .right⟩,
  ⟨4, .zero, .zero, .right, .stay⟩,
  ⟨4, .one, .blank, .right, .right⟩,
  ⟨1, .blank, .zero, .stay, .left⟩,
  ⟨5, .zero, .zero, .left, .right⟩,
  ⟨0, .one, .one, .left, .right⟩,
  ⟨6, .blank, .blank, .right, .stay⟩,
  ⟨1, .one, .zero, .stay, .stay⟩,
  ⟨0, .blank, .one, .left, .stay⟩,
  ⟨3, .zero, .blank, .right, .right⟩,
  ⟨1, .blank, .blank, .right, .stay⟩,
  ⟨2, .one, .one, .stay, .right⟩,
  ⟨3, .one, .one, .right, .left⟩,
  ⟨5, .one, .blank, .stay, .right⟩,
  ⟨1, .zero, .zero, .stay, .left⟩,
  ⟨2, .one, .blank, .right, .left⟩,
  ⟨6, .zero, .blank, .right, .right⟩,
  ⟨1, .blank, .zero, .stay, .stay⟩,
  ⟨4, .zero, .zero, .stay, .right⟩,
  ⟨3, .one, .one, .left, .left⟩,
  ⟨5, .one, .blank, .right, .left⟩,
  ⟨1, .one, .zero, .stay, .left⟩,
  ⟨4, .zero, .blank, .right, .right⟩,
  ⟨2, .blank, .one, .right, .stay⟩,
  ⟨0, .one, .zero, .left, .stay⟩,
  ⟨4, .one, .zero, .left, .right⟩,
  ⟨6, .one, .zero, .stay, .stay⟩,
  ⟨2, .blank, .zero, .left, .stay⟩,
  ⟨3, .blank, .one, .stay, .left⟩,
  ⟨0, .zero, .blank, .left, .left⟩,
  ⟨5, .blank, .blank, .stay, .stay⟩,
  ⟨1, .zero, .blank, .right, .left⟩,
  ⟨0, .one, .blank, .right, .right⟩,
  ⟨1, .blank, .zero, .left, .left⟩,
  ⟨6, .blank, .blank, .left, .right⟩,
  ⟨4, .one, .one, .stay, .left⟩,
  ⟨2, .blank, .zero, .stay, .right⟩,
  ⟨5, .one, .zero, .left, .stay⟩,
  ⟨6, .one, .blank, .left, .stay⟩,
  ⟨1, .zero, .one, .stay, .stay⟩,
  ⟨6, .blank, .zero, .right, .right⟩,
  ⟨4, .blank, .zero, .left, .right⟩,
  ⟨1, .zero, .zero, .right, .left⟩,
  ⟨2, .blank, .zero, .stay, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
