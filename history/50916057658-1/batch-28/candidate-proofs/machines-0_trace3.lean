import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨4, .blank, .zero, .right, .right⟩,
  ⟨2, .blank, .one, .left, .left⟩,
  ⟨3, .one, .one, .right, .stay⟩,
  ⟨2, .one, .blank, .left, .left⟩,
  ⟨3, .blank, .one, .stay, .left⟩,
  ⟨4, .one, .one, .right, .right⟩,
  ⟨2, .zero, .blank, .right, .right⟩,
  ⟨4, .zero, .zero, .stay, .right⟩,
  ⟨2, .blank, .blank, .right, .stay⟩,
  ⟨3, .zero, .blank, .stay, .stay⟩,
  ⟨0, .blank, .one, .left, .right⟩,
  ⟨2, .zero, .one, .left, .left⟩,
  ⟨1, .zero, .zero, .right, .stay⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨1, .one, .blank, .left, .right⟩,
  ⟨2, .zero, .blank, .stay, .left⟩,
  ⟨5, .one, .blank, .right, .left⟩,
  ⟨4, .zero, .blank, .left, .right⟩,
  ⟨1, .zero, .zero, .stay, .right⟩,
  ⟨2, .zero, .blank, .right, .left⟩,
  ⟨6, .zero, .zero, .right, .left⟩,
  ⟨4, .one, .one, .stay, .right⟩,
  ⟨4, .zero, .blank, .left, .stay⟩,
  ⟨2, .one, .blank, .right, .right⟩,
  ⟨6, .one, .blank, .left, .stay⟩,
  ⟨4, .blank, .zero, .right, .left⟩,
  ⟨3, .zero, .zero, .left, .stay⟩,
  ⟨5, .zero, .blank, .stay, .right⟩,
  ⟨6, .blank, .zero, .right, .left⟩,
  ⟨3, .blank, .zero, .stay, .left⟩,
  ⟨3, .zero, .blank, .stay, .stay⟩,
  ⟨6, .one, .one, .stay, .left⟩,
  ⟨5, .one, .zero, .stay, .right⟩,
  ⟨3, .zero, .zero, .stay, .stay⟩,
  ⟨2, .zero, .zero, .left, .stay⟩,
  ⟨1, .blank, .zero, .stay, .right⟩,
  ⟨3, .zero, .blank, .left, .stay⟩,
  ⟨3, .zero, .blank, .right, .left⟩,
  ⟨6, .one, .zero, .left, .right⟩,
  ⟨1, .blank, .zero, .left, .left⟩,
  ⟨2, .zero, .blank, .stay, .right⟩,
  ⟨5, .zero, .blank, .right, .stay⟩,
  ⟨3, .zero, .blank, .stay, .right⟩,
  ⟨0, .one, .zero, .right, .right⟩,
  ⟨2, .blank, .zero, .right, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
