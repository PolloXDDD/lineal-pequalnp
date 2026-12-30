import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨6, .one, .one, .stay, .left⟩,
  ⟨0, .blank, .one, .left, .left⟩,
  ⟨4, .zero, .zero, .left, .stay⟩,
  ⟨2, .zero, .blank, .stay, .right⟩,
  ⟨1, .zero, .one, .right, .right⟩,
  ⟨5, .one, .zero, .left, .stay⟩,
  ⟨6, .blank, .one, .left, .stay⟩,
  ⟨0, .blank, .one, .right, .right⟩,
  ⟨4, .zero, .blank, .right, .right⟩,
  ⟨4, .one, .zero, .stay, .stay⟩,
  ⟨0, .zero, .one, .right, .stay⟩,
  ⟨5, .blank, .zero, .right, .left⟩,
  ⟨6, .one, .zero, .stay, .left⟩,
  ⟨5, .zero, .zero, .left, .right⟩,
  ⟨3, .one, .blank, .right, .left⟩,
  ⟨1, .one, .zero, .right, .right⟩,
  ⟨2, .one, .zero, .left, .left⟩,
  ⟨6, .blank, .blank, .left, .stay⟩,
  ⟨4, .one, .one, .stay, .right⟩,
  ⟨0, .one, .blank, .stay, .left⟩,
  ⟨6, .blank, .blank, .right, .stay⟩,
  ⟨3, .one, .zero, .right, .stay⟩,
  ⟨6, .one, .blank, .left, .left⟩,
  ⟨6, .zero, .blank, .right, .stay⟩,
  ⟨6, .blank, .one, .stay, .left⟩,
  ⟨6, .zero, .zero, .right, .left⟩,
  ⟨0, .zero, .one, .stay, .stay⟩,
  ⟨2, .blank, .one, .right, .stay⟩,
  ⟨5, .zero, .blank, .left, .left⟩,
  ⟨3, .zero, .zero, .right, .left⟩,
  ⟨3, .one, .blank, .left, .right⟩,
  ⟨2, .one, .blank, .right, .stay⟩,
  ⟨5, .one, .one, .right, .stay⟩,
  ⟨2, .zero, .zero, .left, .left⟩,
  ⟨6, .zero, .zero, .right, .left⟩,
  ⟨0, .zero, .blank, .left, .right⟩,
  ⟨2, .blank, .zero, .right, .stay⟩,
  ⟨4, .blank, .zero, .stay, .stay⟩,
  ⟨2, .zero, .zero, .left, .right⟩,
  ⟨5, .one, .one, .stay, .stay⟩,
  ⟨0, .blank, .one, .stay, .stay⟩,
  ⟨5, .blank, .blank, .left, .stay⟩,
  ⟨2, .zero, .blank, .stay, .stay⟩,
  ⟨4, .one, .zero, .right, .right⟩,
  ⟨5, .blank, .blank, .stay, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
