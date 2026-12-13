import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨1, .blank, .blank, .right, .stay⟩,
  ⟨2, .blank, .blank, .right, .stay⟩,
  ⟨2, .blank, .zero, .left, .right⟩,
  ⟨3, .blank, .zero, .right, .stay⟩,
  ⟨0, .one, .one, .left, .left⟩,
  ⟨0, .blank, .zero, .stay, .left⟩,
  ⟨6, .blank, .zero, .stay, .left⟩,
  ⟨3, .blank, .zero, .stay, .left⟩,
  ⟨2, .blank, .zero, .left, .stay⟩,
  ⟨3, .one, .blank, .right, .right⟩,
  ⟨0, .blank, .one, .stay, .stay⟩,
  ⟨3, .one, .one, .right, .stay⟩,
  ⟨4, .zero, .one, .right, .stay⟩,
  ⟨5, .one, .zero, .left, .left⟩,
  ⟨6, .one, .blank, .stay, .stay⟩,
  ⟨5, .zero, .blank, .right, .stay⟩,
  ⟨0, .zero, .zero, .stay, .left⟩,
  ⟨3, .blank, .blank, .right, .right⟩,
  ⟨6, .one, .blank, .right, .stay⟩,
  ⟨2, .blank, .zero, .left, .left⟩,
  ⟨1, .blank, .blank, .right, .stay⟩,
  ⟨5, .zero, .zero, .stay, .right⟩,
  ⟨4, .zero, .blank, .right, .left⟩,
  ⟨6, .one, .one, .left, .right⟩,
  ⟨6, .blank, .one, .stay, .stay⟩,
  ⟨6, .one, .zero, .left, .stay⟩,
  ⟨3, .one, .zero, .left, .right⟩,
  ⟨2, .zero, .zero, .left, .left⟩,
  ⟨0, .one, .one, .stay, .stay⟩,
  ⟨3, .blank, .one, .stay, .stay⟩,
  ⟨2, .zero, .blank, .right, .right⟩,
  ⟨5, .zero, .zero, .left, .right⟩,
  ⟨4, .zero, .zero, .left, .stay⟩,
  ⟨0, .blank, .one, .right, .left⟩,
  ⟨2, .one, .blank, .left, .stay⟩,
  ⟨0, .zero, .blank, .stay, .stay⟩,
  ⟨5, .one, .one, .right, .left⟩,
  ⟨4, .one, .blank, .stay, .right⟩,
  ⟨5, .blank, .one, .stay, .stay⟩,
  ⟨1, .zero, .blank, .stay, .stay⟩,
  ⟨6, .zero, .blank, .stay, .left⟩,
  ⟨1, .one, .one, .right, .stay⟩,
  ⟨4, .one, .one, .stay, .stay⟩,
  ⟨3, .zero, .one, .left, .left⟩,
  ⟨3, .one, .blank, .stay, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
