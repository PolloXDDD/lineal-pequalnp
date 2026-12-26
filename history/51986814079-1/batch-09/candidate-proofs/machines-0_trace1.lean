import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨2, .blank, .blank, .left, .stay⟩,
  ⟨4, .zero, .blank, .right, .left⟩,
  ⟨4, .one, .blank, .stay, .left⟩,
  ⟨4, .one, .one, .right, .left⟩,
  ⟨4, .one, .zero, .stay, .left⟩,
  ⟨0, .zero, .one, .right, .left⟩,
  ⟨1, .blank, .blank, .right, .left⟩,
  ⟨1, .blank, .blank, .stay, .left⟩,
  ⟨2, .zero, .blank, .left, .left⟩,
  ⟨3, .blank, .one, .left, .left⟩,
  ⟨6, .blank, .one, .stay, .right⟩,
  ⟨5, .one, .blank, .right, .left⟩,
  ⟨2, .zero, .blank, .left, .stay⟩,
  ⟨0, .one, .zero, .left, .right⟩,
  ⟨5, .blank, .blank, .left, .left⟩,
  ⟨3, .zero, .blank, .left, .right⟩,
  ⟨1, .zero, .zero, .stay, .stay⟩,
  ⟨5, .blank, .zero, .stay, .right⟩,
  ⟨4, .one, .one, .right, .left⟩,
  ⟨3, .one, .blank, .left, .right⟩,
  ⟨4, .zero, .blank, .stay, .right⟩,
  ⟨4, .one, .blank, .stay, .stay⟩,
  ⟨6, .blank, .one, .left, .left⟩,
  ⟨0, .blank, .blank, .right, .right⟩,
  ⟨3, .zero, .one, .stay, .stay⟩,
  ⟨6, .one, .blank, .left, .left⟩,
  ⟨5, .zero, .blank, .stay, .right⟩,
  ⟨0, .one, .blank, .left, .left⟩,
  ⟨2, .blank, .blank, .right, .right⟩,
  ⟨2, .one, .one, .left, .right⟩,
  ⟨6, .zero, .blank, .right, .right⟩,
  ⟨3, .blank, .zero, .stay, .left⟩,
  ⟨2, .blank, .zero, .stay, .left⟩,
  ⟨3, .one, .one, .stay, .left⟩,
  ⟨6, .one, .zero, .right, .stay⟩,
  ⟨6, .zero, .blank, .stay, .right⟩,
  ⟨4, .blank, .zero, .left, .right⟩,
  ⟨2, .one, .one, .stay, .stay⟩,
  ⟨5, .one, .one, .left, .left⟩,
  ⟨6, .zero, .one, .stay, .right⟩,
  ⟨3, .zero, .zero, .right, .stay⟩,
  ⟨3, .blank, .zero, .stay, .left⟩,
  ⟨0, .one, .one, .left, .stay⟩,
  ⟨3, .blank, .zero, .stay, .stay⟩,
  ⟨1, .blank, .one, .stay, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
