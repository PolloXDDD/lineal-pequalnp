import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨3, .one, .one, .left, .right⟩,
  ⟨4, .zero, .blank, .left, .left⟩,
  ⟨0, .one, .one, .left, .right⟩,
  ⟨6, .one, .zero, .stay, .left⟩,
  ⟨0, .one, .one, .right, .left⟩,
  ⟨4, .one, .zero, .stay, .right⟩,
  ⟨6, .zero, .one, .right, .right⟩,
  ⟨3, .one, .one, .right, .stay⟩,
  ⟨1, .one, .one, .stay, .left⟩,
  ⟨2, .blank, .zero, .stay, .right⟩,
  ⟨6, .one, .blank, .left, .left⟩,
  ⟨4, .one, .zero, .stay, .left⟩,
  ⟨2, .blank, .zero, .left, .left⟩,
  ⟨5, .one, .one, .left, .left⟩,
  ⟨6, .blank, .zero, .stay, .right⟩,
  ⟨4, .one, .blank, .left, .left⟩,
  ⟨5, .one, .blank, .right, .right⟩,
  ⟨3, .zero, .zero, .right, .stay⟩,
  ⟨5, .zero, .zero, .right, .left⟩,
  ⟨4, .zero, .one, .left, .right⟩,
  ⟨3, .one, .zero, .left, .stay⟩,
  ⟨5, .blank, .blank, .stay, .left⟩,
  ⟨0, .one, .one, .left, .stay⟩,
  ⟨2, .zero, .zero, .stay, .right⟩,
  ⟨2, .blank, .zero, .left, .right⟩,
  ⟨3, .zero, .blank, .right, .stay⟩,
  ⟨1, .one, .zero, .stay, .left⟩,
  ⟨4, .zero, .zero, .right, .left⟩,
  ⟨5, .blank, .zero, .stay, .stay⟩,
  ⟨3, .one, .one, .stay, .right⟩,
  ⟨2, .zero, .one, .right, .stay⟩,
  ⟨1, .zero, .blank, .stay, .stay⟩,
  ⟨5, .blank, .blank, .right, .stay⟩,
  ⟨0, .zero, .zero, .right, .right⟩,
  ⟨5, .one, .one, .right, .left⟩,
  ⟨6, .blank, .zero, .left, .stay⟩,
  ⟨4, .zero, .one, .left, .stay⟩,
  ⟨2, .zero, .blank, .stay, .stay⟩,
  ⟨5, .blank, .one, .right, .stay⟩,
  ⟨5, .blank, .one, .stay, .right⟩,
  ⟨5, .zero, .blank, .stay, .left⟩,
  ⟨0, .one, .one, .right, .right⟩,
  ⟨4, .blank, .one, .left, .right⟩,
  ⟨5, .blank, .zero, .right, .stay⟩,
  ⟨3, .blank, .one, .stay, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
