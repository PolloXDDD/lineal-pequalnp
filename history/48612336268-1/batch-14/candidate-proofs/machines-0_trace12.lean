import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨6, .zero, .blank, .stay, .right⟩,
  ⟨4, .one, .one, .left, .right⟩,
  ⟨4, .zero, .one, .stay, .left⟩,
  ⟨4, .blank, .zero, .right, .stay⟩,
  ⟨4, .one, .blank, .left, .right⟩,
  ⟨0, .blank, .zero, .right, .right⟩,
  ⟨0, .blank, .zero, .stay, .right⟩,
  ⟨4, .one, .blank, .stay, .left⟩,
  ⟨5, .one, .one, .left, .stay⟩,
  ⟨0, .blank, .blank, .left, .stay⟩,
  ⟨4, .one, .blank, .stay, .left⟩,
  ⟨2, .zero, .blank, .stay, .left⟩,
  ⟨2, .one, .zero, .stay, .stay⟩,
  ⟨6, .blank, .zero, .right, .left⟩,
  ⟨1, .one, .blank, .stay, .right⟩,
  ⟨4, .one, .blank, .stay, .right⟩,
  ⟨6, .blank, .blank, .right, .left⟩,
  ⟨2, .one, .zero, .right, .right⟩,
  ⟨5, .blank, .zero, .stay, .stay⟩,
  ⟨0, .blank, .blank, .left, .left⟩,
  ⟨5, .one, .one, .right, .right⟩,
  ⟨4, .one, .blank, .left, .stay⟩,
  ⟨5, .one, .blank, .stay, .right⟩,
  ⟨6, .one, .one, .right, .stay⟩,
  ⟨1, .zero, .blank, .right, .left⟩,
  ⟨6, .blank, .zero, .stay, .stay⟩,
  ⟨1, .one, .one, .right, .stay⟩,
  ⟨0, .blank, .one, .right, .right⟩,
  ⟨2, .zero, .one, .right, .right⟩,
  ⟨5, .zero, .one, .right, .stay⟩,
  ⟨5, .one, .zero, .stay, .stay⟩,
  ⟨1, .blank, .zero, .right, .stay⟩,
  ⟨5, .one, .zero, .stay, .stay⟩,
  ⟨3, .one, .one, .right, .left⟩,
  ⟨4, .one, .blank, .stay, .left⟩,
  ⟨0, .zero, .blank, .left, .right⟩,
  ⟨2, .zero, .blank, .stay, .left⟩,
  ⟨6, .zero, .blank, .stay, .stay⟩,
  ⟨0, .blank, .blank, .stay, .right⟩,
  ⟨3, .zero, .blank, .stay, .left⟩,
  ⟨4, .one, .zero, .stay, .right⟩,
  ⟨5, .blank, .one, .stay, .right⟩,
  ⟨3, .blank, .blank, .right, .right⟩,
  ⟨4, .blank, .one, .stay, .stay⟩,
  ⟨2, .blank, .blank, .right, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
