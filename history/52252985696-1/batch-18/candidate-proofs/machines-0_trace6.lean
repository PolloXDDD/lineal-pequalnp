import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨3, .blank, .blank, .right, .stay⟩,
  ⟨1, .zero, .zero, .right, .stay⟩,
  ⟨2, .zero, .zero, .stay, .left⟩,
  ⟨3, .blank, .one, .right, .left⟩,
  ⟨2, .one, .blank, .right, .right⟩,
  ⟨0, .blank, .blank, .stay, .left⟩,
  ⟨0, .one, .one, .stay, .right⟩,
  ⟨4, .blank, .blank, .right, .right⟩,
  ⟨0, .zero, .zero, .right, .left⟩,
  ⟨6, .zero, .blank, .left, .left⟩,
  ⟨1, .blank, .one, .stay, .right⟩,
  ⟨2, .one, .blank, .stay, .right⟩,
  ⟨3, .one, .blank, .right, .stay⟩,
  ⟨4, .blank, .blank, .left, .right⟩,
  ⟨2, .one, .one, .right, .left⟩,
  ⟨0, .one, .zero, .right, .right⟩,
  ⟨4, .blank, .blank, .right, .right⟩,
  ⟨6, .zero, .blank, .stay, .stay⟩,
  ⟨6, .one, .zero, .left, .right⟩,
  ⟨4, .one, .zero, .stay, .right⟩,
  ⟨4, .blank, .blank, .stay, .stay⟩,
  ⟨6, .blank, .zero, .stay, .stay⟩,
  ⟨1, .zero, .one, .stay, .left⟩,
  ⟨5, .blank, .zero, .stay, .right⟩,
  ⟨1, .one, .blank, .left, .stay⟩,
  ⟨5, .one, .blank, .left, .right⟩,
  ⟨4, .zero, .zero, .stay, .left⟩,
  ⟨2, .zero, .zero, .stay, .right⟩,
  ⟨3, .blank, .zero, .stay, .stay⟩,
  ⟨5, .zero, .blank, .left, .stay⟩,
  ⟨6, .zero, .blank, .stay, .right⟩,
  ⟨1, .zero, .blank, .left, .right⟩,
  ⟨6, .one, .zero, .right, .stay⟩,
  ⟨5, .blank, .zero, .left, .left⟩,
  ⟨4, .one, .one, .right, .right⟩,
  ⟨1, .zero, .zero, .stay, .left⟩,
  ⟨5, .zero, .one, .left, .stay⟩,
  ⟨4, .one, .zero, .right, .right⟩,
  ⟨1, .blank, .blank, .right, .left⟩,
  ⟨4, .blank, .one, .stay, .stay⟩,
  ⟨6, .one, .zero, .left, .right⟩,
  ⟨6, .zero, .zero, .left, .stay⟩,
  ⟨0, .one, .zero, .stay, .stay⟩,
  ⟨5, .one, .blank, .right, .right⟩,
  ⟨6, .zero, .zero, .right, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
