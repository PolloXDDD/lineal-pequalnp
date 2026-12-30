import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨4, .one, .zero, .stay, .left⟩,
  ⟨6, .one, .one, .stay, .right⟩,
  ⟨1, .one, .zero, .left, .left⟩,
  ⟨1, .one, .blank, .left, .stay⟩,
  ⟨1, .blank, .blank, .left, .left⟩,
  ⟨5, .blank, .blank, .right, .right⟩,
  ⟨1, .blank, .one, .left, .right⟩,
  ⟨3, .blank, .blank, .right, .left⟩,
  ⟨2, .blank, .blank, .stay, .right⟩,
  ⟨3, .blank, .zero, .left, .left⟩,
  ⟨3, .zero, .zero, .left, .stay⟩,
  ⟨0, .one, .zero, .right, .stay⟩,
  ⟨3, .blank, .blank, .stay, .left⟩,
  ⟨3, .one, .blank, .right, .stay⟩,
  ⟨0, .blank, .zero, .stay, .left⟩,
  ⟨4, .one, .zero, .stay, .right⟩,
  ⟨0, .one, .zero, .left, .stay⟩,
  ⟨6, .zero, .zero, .left, .stay⟩,
  ⟨5, .one, .zero, .right, .stay⟩,
  ⟨0, .one, .zero, .right, .right⟩,
  ⟨1, .blank, .one, .left, .left⟩,
  ⟨5, .zero, .one, .left, .stay⟩,
  ⟨3, .zero, .one, .stay, .right⟩,
  ⟨1, .blank, .blank, .left, .right⟩,
  ⟨6, .one, .one, .right, .left⟩,
  ⟨1, .blank, .blank, .left, .right⟩,
  ⟨1, .blank, .zero, .right, .right⟩,
  ⟨2, .blank, .one, .left, .stay⟩,
  ⟨0, .blank, .zero, .right, .left⟩,
  ⟨2, .blank, .blank, .stay, .left⟩,
  ⟨4, .blank, .zero, .left, .left⟩,
  ⟨6, .blank, .one, .stay, .left⟩,
  ⟨3, .zero, .one, .left, .stay⟩,
  ⟨4, .blank, .blank, .stay, .left⟩,
  ⟨4, .blank, .one, .stay, .right⟩,
  ⟨2, .blank, .one, .stay, .stay⟩,
  ⟨4, .zero, .blank, .stay, .stay⟩,
  ⟨4, .blank, .one, .right, .right⟩,
  ⟨1, .one, .blank, .left, .stay⟩,
  ⟨4, .zero, .blank, .left, .right⟩,
  ⟨3, .zero, .blank, .left, .stay⟩,
  ⟨3, .blank, .zero, .left, .stay⟩,
  ⟨2, .one, .zero, .stay, .right⟩,
  ⟨0, .zero, .zero, .right, .right⟩,
  ⟨2, .blank, .zero, .right, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
