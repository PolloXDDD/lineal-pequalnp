import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨5, .blank, .one, .left, .right⟩,
  ⟨3, .zero, .one, .stay, .right⟩,
  ⟨0, .one, .blank, .right, .right⟩,
  ⟨2, .one, .blank, .right, .stay⟩,
  ⟨6, .blank, .zero, .right, .left⟩,
  ⟨3, .zero, .one, .left, .stay⟩,
  ⟨3, .one, .one, .stay, .left⟩,
  ⟨5, .zero, .one, .right, .left⟩,
  ⟨4, .zero, .zero, .right, .left⟩,
  ⟨6, .blank, .one, .right, .left⟩,
  ⟨6, .one, .blank, .stay, .right⟩,
  ⟨6, .blank, .one, .stay, .left⟩,
  ⟨6, .blank, .zero, .right, .left⟩,
  ⟨0, .one, .blank, .left, .stay⟩,
  ⟨4, .zero, .zero, .left, .stay⟩,
  ⟨0, .blank, .zero, .left, .left⟩,
  ⟨0, .zero, .blank, .right, .right⟩,
  ⟨0, .blank, .zero, .stay, .left⟩,
  ⟨3, .blank, .one, .left, .stay⟩,
  ⟨2, .zero, .blank, .stay, .right⟩,
  ⟨3, .zero, .blank, .right, .left⟩,
  ⟨2, .blank, .one, .left, .left⟩,
  ⟨1, .zero, .blank, .stay, .stay⟩,
  ⟨5, .zero, .one, .stay, .left⟩,
  ⟨2, .blank, .blank, .left, .right⟩,
  ⟨1, .blank, .one, .left, .stay⟩,
  ⟨5, .one, .one, .right, .right⟩,
  ⟨0, .zero, .zero, .right, .right⟩,
  ⟨2, .blank, .zero, .right, .right⟩,
  ⟨3, .blank, .zero, .left, .left⟩,
  ⟨0, .blank, .zero, .stay, .stay⟩,
  ⟨4, .blank, .one, .stay, .left⟩,
  ⟨4, .zero, .blank, .left, .left⟩,
  ⟨0, .one, .zero, .stay, .right⟩,
  ⟨0, .zero, .one, .left, .stay⟩,
  ⟨4, .blank, .zero, .stay, .stay⟩,
  ⟨5, .one, .blank, .right, .right⟩,
  ⟨4, .one, .zero, .right, .right⟩,
  ⟨6, .one, .blank, .right, .stay⟩,
  ⟨3, .zero, .blank, .right, .right⟩,
  ⟨0, .one, .zero, .stay, .right⟩,
  ⟨6, .blank, .blank, .stay, .stay⟩,
  ⟨4, .zero, .one, .left, .stay⟩,
  ⟨4, .one, .zero, .right, .stay⟩,
  ⟨0, .one, .one, .stay, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
