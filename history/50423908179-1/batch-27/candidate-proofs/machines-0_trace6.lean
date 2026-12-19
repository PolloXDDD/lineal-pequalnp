import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨0, .blank, .one, .right, .right⟩,
  ⟨1, .blank, .blank, .stay, .left⟩,
  ⟨2, .blank, .blank, .stay, .stay⟩,
  ⟨4, .zero, .zero, .stay, .left⟩,
  ⟨0, .blank, .blank, .stay, .stay⟩,
  ⟨6, .blank, .zero, .left, .left⟩,
  ⟨3, .zero, .blank, .left, .right⟩,
  ⟨3, .blank, .zero, .left, .right⟩,
  ⟨5, .one, .zero, .right, .stay⟩,
  ⟨4, .blank, .zero, .stay, .right⟩,
  ⟨4, .blank, .blank, .left, .stay⟩,
  ⟨0, .blank, .blank, .left, .right⟩,
  ⟨6, .one, .one, .left, .stay⟩,
  ⟨3, .zero, .blank, .right, .left⟩,
  ⟨6, .one, .zero, .right, .stay⟩,
  ⟨0, .blank, .blank, .left, .left⟩,
  ⟨2, .zero, .blank, .right, .stay⟩,
  ⟨1, .zero, .blank, .stay, .right⟩,
  ⟨6, .one, .blank, .right, .left⟩,
  ⟨3, .one, .zero, .stay, .stay⟩,
  ⟨4, .zero, .one, .right, .stay⟩,
  ⟨5, .blank, .blank, .left, .stay⟩,
  ⟨0, .blank, .zero, .right, .left⟩,
  ⟨1, .one, .zero, .stay, .right⟩,
  ⟨4, .zero, .blank, .right, .right⟩,
  ⟨0, .zero, .zero, .stay, .stay⟩,
  ⟨4, .zero, .zero, .stay, .left⟩,
  ⟨4, .blank, .zero, .right, .right⟩,
  ⟨5, .zero, .blank, .stay, .left⟩,
  ⟨0, .one, .zero, .left, .left⟩,
  ⟨4, .zero, .zero, .stay, .right⟩,
  ⟨1, .zero, .zero, .left, .stay⟩,
  ⟨6, .zero, .one, .right, .stay⟩,
  ⟨1, .blank, .blank, .stay, .right⟩,
  ⟨0, .blank, .blank, .left, .left⟩,
  ⟨3, .blank, .blank, .stay, .stay⟩,
  ⟨5, .zero, .one, .right, .right⟩,
  ⟨4, .blank, .blank, .stay, .left⟩,
  ⟨2, .blank, .blank, .left, .stay⟩,
  ⟨4, .one, .zero, .stay, .stay⟩,
  ⟨4, .blank, .one, .left, .right⟩,
  ⟨3, .zero, .zero, .left, .right⟩,
  ⟨2, .zero, .zero, .stay, .right⟩,
  ⟨1, .blank, .blank, .left, .left⟩,
  ⟨4, .zero, .blank, .left, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
