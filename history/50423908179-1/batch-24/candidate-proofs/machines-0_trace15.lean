import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨3, .blank, .zero, .right, .right⟩,
  ⟨0, .blank, .blank, .right, .stay⟩,
  ⟨5, .blank, .one, .stay, .right⟩,
  ⟨0, .one, .blank, .right, .stay⟩,
  ⟨1, .one, .zero, .right, .stay⟩,
  ⟨4, .zero, .zero, .stay, .stay⟩,
  ⟨6, .blank, .blank, .left, .right⟩,
  ⟨3, .one, .blank, .stay, .right⟩,
  ⟨3, .blank, .blank, .right, .right⟩,
  ⟨1, .zero, .blank, .stay, .stay⟩,
  ⟨6, .zero, .one, .stay, .left⟩,
  ⟨2, .blank, .zero, .right, .left⟩,
  ⟨4, .blank, .one, .left, .stay⟩,
  ⟨1, .one, .one, .right, .left⟩,
  ⟨0, .blank, .zero, .left, .stay⟩,
  ⟨0, .one, .zero, .stay, .left⟩,
  ⟨4, .one, .blank, .left, .right⟩,
  ⟨1, .blank, .blank, .stay, .stay⟩,
  ⟨4, .blank, .blank, .stay, .left⟩,
  ⟨2, .zero, .blank, .left, .left⟩,
  ⟨4, .zero, .one, .left, .right⟩,
  ⟨2, .zero, .one, .right, .left⟩,
  ⟨4, .one, .blank, .left, .left⟩,
  ⟨3, .one, .blank, .right, .left⟩,
  ⟨6, .zero, .one, .stay, .right⟩,
  ⟨4, .zero, .one, .left, .stay⟩,
  ⟨2, .zero, .one, .left, .left⟩,
  ⟨0, .blank, .zero, .stay, .right⟩,
  ⟨5, .one, .zero, .left, .right⟩,
  ⟨0, .blank, .one, .left, .stay⟩,
  ⟨5, .zero, .one, .right, .right⟩,
  ⟨5, .zero, .one, .left, .stay⟩,
  ⟨4, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨4, .blank, .blank, .left, .left⟩,
  ⟨4, .zero, .blank, .stay, .right⟩,
  ⟨0, .zero, .zero, .stay, .stay⟩,
  ⟨0, .one, .zero, .left, .right⟩,
  ⟨0, .one, .one, .right, .right⟩,
  ⟨1, .blank, .one, .left, .right⟩,
  ⟨4, .zero, .zero, .right, .stay⟩,
  ⟨0, .zero, .zero, .left, .right⟩,
  ⟨5, .blank, .blank, .stay, .right⟩,
  ⟨0, .one, .zero, .left, .stay⟩,
  ⟨5, .blank, .blank, .right, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
