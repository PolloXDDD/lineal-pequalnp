import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨3, .one, .one, .stay, .right⟩,
  ⟨4, .zero, .zero, .stay, .right⟩,
  ⟨3, .zero, .blank, .right, .left⟩,
  ⟨0, .blank, .zero, .right, .stay⟩,
  ⟨3, .zero, .blank, .right, .left⟩,
  ⟨3, .one, .blank, .stay, .right⟩,
  ⟨4, .one, .blank, .left, .stay⟩,
  ⟨6, .one, .zero, .stay, .stay⟩,
  ⟨2, .one, .zero, .stay, .right⟩,
  ⟨3, .one, .blank, .left, .stay⟩,
  ⟨4, .one, .one, .stay, .left⟩,
  ⟨6, .blank, .blank, .right, .stay⟩,
  ⟨0, .zero, .blank, .right, .stay⟩,
  ⟨6, .one, .one, .left, .left⟩,
  ⟨3, .zero, .blank, .right, .left⟩,
  ⟨2, .blank, .zero, .stay, .stay⟩,
  ⟨4, .one, .one, .right, .right⟩,
  ⟨3, .one, .blank, .right, .stay⟩,
  ⟨4, .zero, .zero, .stay, .right⟩,
  ⟨0, .blank, .one, .stay, .right⟩,
  ⟨2, .zero, .zero, .right, .stay⟩,
  ⟨2, .one, .blank, .stay, .left⟩,
  ⟨5, .one, .blank, .left, .left⟩,
  ⟨2, .one, .zero, .left, .stay⟩,
  ⟨0, .one, .one, .right, .stay⟩,
  ⟨2, .blank, .one, .left, .right⟩,
  ⟨5, .blank, .zero, .left, .right⟩,
  ⟨3, .blank, .blank, .left, .left⟩,
  ⟨4, .blank, .zero, .right, .left⟩,
  ⟨5, .zero, .one, .right, .stay⟩,
  ⟨1, .zero, .one, .stay, .left⟩,
  ⟨6, .zero, .blank, .stay, .right⟩,
  ⟨2, .zero, .blank, .right, .right⟩,
  ⟨4, .one, .one, .right, .left⟩,
  ⟨6, .zero, .one, .left, .right⟩,
  ⟨3, .blank, .blank, .left, .right⟩,
  ⟨0, .blank, .one, .left, .stay⟩,
  ⟨1, .blank, .zero, .stay, .right⟩,
  ⟨6, .one, .blank, .stay, .right⟩,
  ⟨0, .blank, .zero, .left, .right⟩,
  ⟨2, .blank, .blank, .left, .stay⟩,
  ⟨4, .one, .blank, .left, .stay⟩,
  ⟨4, .blank, .one, .right, .left⟩,
  ⟨3, .one, .zero, .left, .right⟩,
  ⟨0, .zero, .one, .left, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
