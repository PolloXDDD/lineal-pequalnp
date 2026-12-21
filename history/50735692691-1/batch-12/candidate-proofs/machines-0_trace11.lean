import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨2, .one, .zero, .right, .stay⟩,
  ⟨5, .one, .zero, .left, .stay⟩,
  ⟨2, .one, .one, .left, .stay⟩,
  ⟨4, .one, .blank, .right, .stay⟩,
  ⟨2, .one, .one, .stay, .left⟩,
  ⟨5, .one, .zero, .stay, .stay⟩,
  ⟨3, .zero, .zero, .stay, .stay⟩,
  ⟨5, .one, .blank, .stay, .left⟩,
  ⟨5, .blank, .one, .left, .right⟩,
  ⟨2, .one, .zero, .left, .left⟩,
  ⟨5, .blank, .blank, .stay, .right⟩,
  ⟨0, .one, .one, .right, .left⟩,
  ⟨2, .one, .blank, .right, .stay⟩,
  ⟨4, .blank, .zero, .right, .right⟩,
  ⟨1, .one, .one, .right, .stay⟩,
  ⟨1, .blank, .zero, .left, .stay⟩,
  ⟨4, .blank, .zero, .left, .right⟩,
  ⟨4, .blank, .zero, .right, .stay⟩,
  ⟨2, .one, .blank, .stay, .right⟩,
  ⟨1, .zero, .zero, .stay, .right⟩,
  ⟨4, .zero, .blank, .stay, .stay⟩,
  ⟨6, .zero, .blank, .stay, .right⟩,
  ⟨2, .zero, .one, .stay, .left⟩,
  ⟨6, .zero, .blank, .right, .left⟩,
  ⟨3, .zero, .blank, .right, .stay⟩,
  ⟨3, .blank, .one, .stay, .right⟩,
  ⟨0, .one, .one, .left, .stay⟩,
  ⟨3, .zero, .zero, .right, .stay⟩,
  ⟨3, .one, .zero, .left, .left⟩,
  ⟨5, .one, .blank, .stay, .stay⟩,
  ⟨0, .blank, .blank, .stay, .stay⟩,
  ⟨5, .one, .blank, .left, .right⟩,
  ⟨4, .zero, .one, .right, .stay⟩,
  ⟨0, .blank, .blank, .stay, .stay⟩,
  ⟨0, .zero, .blank, .right, .right⟩,
  ⟨3, .blank, .zero, .right, .left⟩,
  ⟨1, .one, .blank, .right, .left⟩,
  ⟨4, .zero, .one, .stay, .stay⟩,
  ⟨1, .blank, .one, .left, .right⟩,
  ⟨5, .blank, .one, .right, .left⟩,
  ⟨4, .zero, .one, .left, .right⟩,
  ⟨4, .zero, .blank, .stay, .right⟩,
  ⟨0, .zero, .blank, .left, .right⟩,
  ⟨6, .blank, .zero, .left, .stay⟩,
  ⟨0, .one, .blank, .left, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
