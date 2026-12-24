import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨6, .one, .zero, .stay, .stay⟩,
  ⟨4, .zero, .blank, .stay, .stay⟩,
  ⟨2, .one, .blank, .left, .stay⟩,
  ⟨4, .zero, .one, .left, .stay⟩,
  ⟨1, .one, .one, .right, .left⟩,
  ⟨4, .zero, .one, .right, .left⟩,
  ⟨6, .zero, .blank, .left, .left⟩,
  ⟨6, .one, .one, .right, .right⟩,
  ⟨0, .blank, .one, .stay, .left⟩,
  ⟨3, .blank, .zero, .left, .right⟩,
  ⟨6, .one, .zero, .stay, .left⟩,
  ⟨5, .blank, .zero, .right, .stay⟩,
  ⟨6, .zero, .one, .left, .left⟩,
  ⟨3, .blank, .blank, .stay, .left⟩,
  ⟨5, .one, .one, .left, .right⟩,
  ⟨3, .zero, .one, .left, .left⟩,
  ⟨6, .blank, .one, .stay, .stay⟩,
  ⟨3, .one, .zero, .stay, .left⟩,
  ⟨0, .one, .blank, .stay, .stay⟩,
  ⟨6, .zero, .one, .stay, .left⟩,
  ⟨0, .blank, .zero, .right, .stay⟩,
  ⟨5, .zero, .one, .stay, .stay⟩,
  ⟨1, .one, .zero, .stay, .left⟩,
  ⟨3, .zero, .one, .right, .left⟩,
  ⟨0, .zero, .blank, .stay, .right⟩,
  ⟨6, .blank, .blank, .left, .stay⟩,
  ⟨1, .one, .zero, .left, .right⟩,
  ⟨5, .blank, .zero, .right, .stay⟩,
  ⟨2, .zero, .zero, .left, .stay⟩,
  ⟨4, .zero, .blank, .left, .left⟩,
  ⟨0, .blank, .one, .stay, .stay⟩,
  ⟨2, .blank, .one, .left, .right⟩,
  ⟨4, .zero, .one, .stay, .stay⟩,
  ⟨4, .one, .blank, .right, .right⟩,
  ⟨2, .blank, .blank, .right, .right⟩,
  ⟨2, .one, .blank, .left, .stay⟩,
  ⟨0, .zero, .one, .left, .stay⟩,
  ⟨5, .blank, .one, .left, .right⟩,
  ⟨6, .blank, .blank, .left, .left⟩,
  ⟨5, .blank, .zero, .stay, .stay⟩,
  ⟨1, .blank, .zero, .right, .stay⟩,
  ⟨4, .blank, .one, .right, .left⟩,
  ⟨0, .zero, .blank, .left, .right⟩,
  ⟨5, .blank, .one, .right, .stay⟩,
  ⟨5, .blank, .zero, .stay, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
