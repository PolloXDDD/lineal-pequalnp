import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨1, .blank, .blank, .right, .right⟩,
  ⟨2, .blank, .one, .left, .right⟩,
  ⟨2, .blank, .one, .right, .right⟩,
  ⟨6, .blank, .one, .left, .stay⟩,
  ⟨4, .blank, .one, .stay, .right⟩,
  ⟨6, .one, .blank, .stay, .stay⟩,
  ⟨5, .blank, .zero, .stay, .stay⟩,
  ⟨3, .blank, .zero, .stay, .right⟩,
  ⟨4, .one, .blank, .stay, .right⟩,
  ⟨3, .blank, .zero, .left, .stay⟩,
  ⟨6, .one, .one, .right, .stay⟩,
  ⟨3, .zero, .zero, .left, .stay⟩,
  ⟨4, .blank, .one, .left, .stay⟩,
  ⟨4, .blank, .zero, .stay, .left⟩,
  ⟨3, .zero, .one, .left, .left⟩,
  ⟨1, .zero, .zero, .left, .right⟩,
  ⟨2, .one, .blank, .left, .right⟩,
  ⟨0, .blank, .blank, .right, .stay⟩,
  ⟨1, .one, .blank, .stay, .left⟩,
  ⟨1, .one, .blank, .stay, .left⟩,
  ⟨2, .blank, .blank, .left, .stay⟩,
  ⟨1, .zero, .blank, .right, .right⟩,
  ⟨4, .one, .one, .stay, .right⟩,
  ⟨6, .blank, .blank, .left, .right⟩,
  ⟨3, .one, .zero, .right, .left⟩,
  ⟨0, .blank, .blank, .right, .left⟩,
  ⟨2, .one, .zero, .right, .stay⟩,
  ⟨3, .one, .one, .stay, .stay⟩,
  ⟨6, .zero, .zero, .left, .left⟩,
  ⟨3, .zero, .blank, .right, .stay⟩,
  ⟨1, .zero, .blank, .right, .stay⟩,
  ⟨0, .zero, .zero, .stay, .stay⟩,
  ⟨6, .one, .blank, .stay, .right⟩,
  ⟨5, .blank, .blank, .stay, .right⟩,
  ⟨6, .blank, .one, .right, .left⟩,
  ⟨0, .blank, .zero, .stay, .left⟩,
  ⟨3, .zero, .zero, .right, .left⟩,
  ⟨6, .blank, .zero, .left, .stay⟩,
  ⟨1, .blank, .blank, .right, .right⟩,
  ⟨6, .zero, .blank, .right, .stay⟩,
  ⟨2, .zero, .zero, .left, .right⟩,
  ⟨3, .blank, .blank, .right, .left⟩,
  ⟨4, .one, .zero, .stay, .left⟩,
  ⟨5, .blank, .one, .right, .stay⟩,
  ⟨4, .zero, .blank, .right, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
