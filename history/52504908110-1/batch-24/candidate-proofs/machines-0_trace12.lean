import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨6, .zero, .one, .left, .stay⟩,
  ⟨2, .blank, .one, .right, .stay⟩,
  ⟨1, .zero, .one, .right, .stay⟩,
  ⟨4, .zero, .zero, .left, .right⟩,
  ⟨5, .blank, .zero, .right, .left⟩,
  ⟨4, .blank, .blank, .stay, .left⟩,
  ⟨1, .one, .one, .left, .stay⟩,
  ⟨0, .one, .zero, .right, .stay⟩,
  ⟨2, .zero, .blank, .left, .left⟩,
  ⟨4, .blank, .one, .right, .stay⟩,
  ⟨4, .zero, .blank, .right, .right⟩,
  ⟨5, .blank, .blank, .stay, .left⟩,
  ⟨4, .zero, .zero, .stay, .left⟩,
  ⟨4, .one, .zero, .left, .left⟩,
  ⟨6, .blank, .blank, .stay, .right⟩,
  ⟨5, .one, .one, .left, .stay⟩,
  ⟨0, .zero, .one, .right, .stay⟩,
  ⟨5, .blank, .blank, .stay, .stay⟩,
  ⟨6, .blank, .one, .right, .left⟩,
  ⟨3, .one, .blank, .right, .left⟩,
  ⟨4, .blank, .blank, .right, .stay⟩,
  ⟨5, .one, .zero, .stay, .stay⟩,
  ⟨2, .zero, .zero, .right, .right⟩,
  ⟨4, .one, .one, .stay, .stay⟩,
  ⟨3, .one, .zero, .left, .right⟩,
  ⟨0, .one, .zero, .right, .left⟩,
  ⟨0, .zero, .zero, .left, .right⟩,
  ⟨6, .zero, .zero, .right, .right⟩,
  ⟨1, .zero, .zero, .left, .right⟩,
  ⟨3, .blank, .one, .stay, .left⟩,
  ⟨5, .blank, .blank, .left, .stay⟩,
  ⟨6, .one, .one, .stay, .right⟩,
  ⟨0, .zero, .one, .right, .left⟩,
  ⟨0, .one, .blank, .left, .stay⟩,
  ⟨0, .one, .one, .stay, .stay⟩,
  ⟨6, .one, .one, .stay, .right⟩,
  ⟨4, .zero, .one, .stay, .right⟩,
  ⟨4, .one, .one, .left, .left⟩,
  ⟨5, .one, .blank, .stay, .right⟩,
  ⟨2, .zero, .one, .right, .stay⟩,
  ⟨3, .zero, .one, .left, .right⟩,
  ⟨6, .one, .one, .left, .right⟩,
  ⟨3, .zero, .one, .stay, .stay⟩,
  ⟨1, .one, .blank, .stay, .left⟩,
  ⟨3, .blank, .one, .right, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
