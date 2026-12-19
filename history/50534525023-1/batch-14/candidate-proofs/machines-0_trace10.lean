import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨3, .blank, .blank, .left, .right⟩,
  ⟨3, .blank, .zero, .right, .stay⟩,
  ⟨0, .one, .zero, .stay, .stay⟩,
  ⟨2, .one, .blank, .left, .left⟩,
  ⟨2, .one, .zero, .stay, .stay⟩,
  ⟨6, .zero, .one, .stay, .right⟩,
  ⟨5, .one, .one, .right, .left⟩,
  ⟨0, .one, .one, .right, .right⟩,
  ⟨3, .one, .blank, .stay, .stay⟩,
  ⟨4, .one, .zero, .stay, .right⟩,
  ⟨1, .blank, .blank, .stay, .stay⟩,
  ⟨3, .zero, .blank, .left, .left⟩,
  ⟨2, .blank, .blank, .right, .right⟩,
  ⟨2, .blank, .zero, .stay, .stay⟩,
  ⟨1, .zero, .one, .stay, .stay⟩,
  ⟨2, .one, .zero, .stay, .left⟩,
  ⟨6, .blank, .blank, .left, .left⟩,
  ⟨3, .blank, .one, .left, .left⟩,
  ⟨5, .blank, .one, .stay, .left⟩,
  ⟨4, .zero, .blank, .left, .stay⟩,
  ⟨0, .zero, .one, .right, .right⟩,
  ⟨3, .one, .one, .stay, .stay⟩,
  ⟨6, .one, .zero, .right, .right⟩,
  ⟨2, .blank, .one, .left, .stay⟩,
  ⟨1, .blank, .one, .right, .left⟩,
  ⟨6, .one, .one, .right, .stay⟩,
  ⟨4, .zero, .one, .stay, .right⟩,
  ⟨6, .one, .one, .right, .right⟩,
  ⟨3, .one, .one, .left, .right⟩,
  ⟨5, .zero, .zero, .stay, .right⟩,
  ⟨0, .one, .blank, .left, .left⟩,
  ⟨2, .blank, .blank, .right, .right⟩,
  ⟨2, .zero, .one, .stay, .stay⟩,
  ⟨2, .blank, .one, .right, .stay⟩,
  ⟨4, .blank, .zero, .left, .left⟩,
  ⟨1, .one, .zero, .stay, .right⟩,
  ⟨3, .zero, .blank, .stay, .stay⟩,
  ⟨0, .one, .blank, .left, .stay⟩,
  ⟨0, .zero, .zero, .stay, .stay⟩,
  ⟨6, .one, .blank, .right, .left⟩,
  ⟨4, .one, .one, .right, .left⟩,
  ⟨6, .zero, .one, .stay, .left⟩,
  ⟨5, .blank, .blank, .left, .right⟩,
  ⟨2, .one, .zero, .right, .stay⟩,
  ⟨2, .blank, .one, .right, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
