import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨0, .one, .zero, .right, .stay⟩,
  ⟨4, .zero, .blank, .stay, .left⟩,
  ⟨2, .one, .one, .right, .right⟩,
  ⟨4, .zero, .zero, .right, .right⟩,
  ⟨5, .blank, .zero, .stay, .right⟩,
  ⟨2, .blank, .one, .stay, .stay⟩,
  ⟨4, .zero, .zero, .stay, .right⟩,
  ⟨4, .one, .one, .right, .right⟩,
  ⟨3, .zero, .zero, .left, .stay⟩,
  ⟨2, .zero, .blank, .left, .left⟩,
  ⟨2, .blank, .one, .left, .left⟩,
  ⟨0, .blank, .one, .right, .stay⟩,
  ⟨4, .blank, .blank, .right, .right⟩,
  ⟨3, .blank, .zero, .right, .stay⟩,
  ⟨2, .zero, .one, .right, .left⟩,
  ⟨6, .zero, .zero, .right, .stay⟩,
  ⟨3, .one, .zero, .stay, .right⟩,
  ⟨0, .one, .one, .stay, .right⟩,
  ⟨2, .blank, .one, .stay, .stay⟩,
  ⟨0, .blank, .zero, .left, .left⟩,
  ⟨1, .one, .one, .right, .right⟩,
  ⟨0, .blank, .one, .right, .right⟩,
  ⟨6, .one, .blank, .stay, .right⟩,
  ⟨5, .blank, .zero, .stay, .stay⟩,
  ⟨1, .one, .one, .right, .right⟩,
  ⟨4, .one, .one, .right, .stay⟩,
  ⟨0, .one, .zero, .left, .stay⟩,
  ⟨2, .zero, .one, .left, .right⟩,
  ⟨0, .blank, .zero, .stay, .right⟩,
  ⟨6, .zero, .zero, .right, .left⟩,
  ⟨0, .one, .blank, .right, .right⟩,
  ⟨4, .zero, .blank, .stay, .stay⟩,
  ⟨0, .zero, .blank, .stay, .left⟩,
  ⟨5, .blank, .one, .stay, .stay⟩,
  ⟨0, .zero, .zero, .left, .right⟩,
  ⟨0, .blank, .blank, .left, .left⟩,
  ⟨2, .one, .zero, .left, .right⟩,
  ⟨1, .zero, .blank, .left, .right⟩,
  ⟨6, .one, .blank, .left, .stay⟩,
  ⟨5, .blank, .zero, .right, .left⟩,
  ⟨3, .zero, .zero, .left, .right⟩,
  ⟨1, .one, .blank, .right, .stay⟩,
  ⟨2, .one, .blank, .right, .right⟩,
  ⟨1, .one, .zero, .left, .left⟩,
  ⟨5, .one, .one, .right, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
