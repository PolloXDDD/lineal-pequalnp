import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨3, .blank, .one, .left, .left⟩,
  ⟨3, .one, .zero, .right, .stay⟩,
  ⟨4, .zero, .zero, .right, .right⟩,
  ⟨4, .blank, .one, .left, .left⟩,
  ⟨4, .zero, .one, .right, .right⟩,
  ⟨5, .blank, .zero, .left, .left⟩,
  ⟨1, .zero, .zero, .left, .right⟩,
  ⟨0, .blank, .zero, .right, .right⟩,
  ⟨5, .blank, .zero, .stay, .left⟩,
  ⟨0, .zero, .zero, .left, .right⟩,
  ⟨6, .blank, .blank, .left, .stay⟩,
  ⟨3, .zero, .zero, .stay, .stay⟩,
  ⟨4, .blank, .blank, .left, .left⟩,
  ⟨0, .zero, .one, .left, .left⟩,
  ⟨4, .blank, .blank, .right, .right⟩,
  ⟨4, .blank, .blank, .left, .right⟩,
  ⟨3, .one, .zero, .stay, .stay⟩,
  ⟨0, .blank, .zero, .right, .stay⟩,
  ⟨2, .one, .zero, .stay, .stay⟩,
  ⟨4, .blank, .zero, .stay, .right⟩,
  ⟨2, .zero, .blank, .left, .stay⟩,
  ⟨0, .one, .one, .right, .stay⟩,
  ⟨6, .one, .zero, .right, .right⟩,
  ⟨6, .one, .blank, .right, .right⟩,
  ⟨6, .blank, .blank, .left, .stay⟩,
  ⟨6, .zero, .zero, .stay, .right⟩,
  ⟨0, .one, .zero, .left, .left⟩,
  ⟨6, .blank, .zero, .stay, .stay⟩,
  ⟨0, .one, .zero, .left, .stay⟩,
  ⟨1, .zero, .one, .left, .stay⟩,
  ⟨0, .zero, .blank, .stay, .stay⟩,
  ⟨6, .zero, .blank, .right, .right⟩,
  ⟨6, .zero, .zero, .left, .left⟩,
  ⟨0, .one, .one, .right, .right⟩,
  ⟨2, .zero, .blank, .left, .left⟩,
  ⟨0, .blank, .one, .right, .stay⟩,
  ⟨0, .zero, .blank, .stay, .right⟩,
  ⟨6, .blank, .zero, .stay, .stay⟩,
  ⟨1, .blank, .one, .right, .right⟩,
  ⟨4, .zero, .zero, .right, .stay⟩,
  ⟨0, .blank, .zero, .left, .left⟩,
  ⟨0, .blank, .zero, .left, .right⟩,
  ⟨0, .blank, .blank, .stay, .right⟩,
  ⟨5, .blank, .zero, .right, .right⟩,
  ⟨0, .blank, .one, .stay, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
