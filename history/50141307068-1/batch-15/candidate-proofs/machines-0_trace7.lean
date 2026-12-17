import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨3, .one, .zero, .right, .stay⟩,
  ⟨2, .one, .zero, .left, .left⟩,
  ⟨2, .zero, .blank, .right, .stay⟩,
  ⟨0, .blank, .one, .right, .stay⟩,
  ⟨6, .one, .blank, .left, .stay⟩,
  ⟨4, .one, .one, .right, .left⟩,
  ⟨1, .blank, .zero, .stay, .right⟩,
  ⟨5, .blank, .one, .right, .left⟩,
  ⟨0, .zero, .blank, .stay, .left⟩,
  ⟨6, .blank, .zero, .left, .left⟩,
  ⟨5, .zero, .zero, .stay, .left⟩,
  ⟨2, .one, .blank, .right, .stay⟩,
  ⟨3, .zero, .one, .right, .right⟩,
  ⟨2, .blank, .zero, .stay, .left⟩,
  ⟨0, .zero, .zero, .right, .stay⟩,
  ⟨0, .one, .zero, .left, .stay⟩,
  ⟨5, .zero, .blank, .right, .stay⟩,
  ⟨4, .zero, .blank, .right, .stay⟩,
  ⟨2, .one, .blank, .right, .right⟩,
  ⟨6, .one, .blank, .left, .stay⟩,
  ⟨3, .zero, .one, .stay, .right⟩,
  ⟨3, .blank, .zero, .stay, .left⟩,
  ⟨5, .one, .one, .stay, .left⟩,
  ⟨0, .one, .zero, .left, .right⟩,
  ⟨0, .one, .one, .stay, .left⟩,
  ⟨4, .blank, .zero, .stay, .left⟩,
  ⟨2, .zero, .zero, .right, .right⟩,
  ⟨4, .zero, .one, .stay, .stay⟩,
  ⟨1, .blank, .blank, .right, .left⟩,
  ⟨0, .zero, .blank, .left, .right⟩,
  ⟨2, .blank, .zero, .stay, .stay⟩,
  ⟨5, .one, .one, .stay, .right⟩,
  ⟨2, .one, .blank, .stay, .left⟩,
  ⟨5, .zero, .zero, .stay, .right⟩,
  ⟨1, .blank, .zero, .stay, .left⟩,
  ⟨0, .zero, .one, .stay, .right⟩,
  ⟨2, .blank, .one, .stay, .right⟩,
  ⟨5, .one, .one, .right, .stay⟩,
  ⟨6, .one, .blank, .right, .stay⟩,
  ⟨4, .one, .one, .left, .left⟩,
  ⟨1, .one, .one, .left, .right⟩,
  ⟨5, .blank, .one, .left, .right⟩,
  ⟨4, .blank, .one, .left, .right⟩,
  ⟨6, .blank, .blank, .stay, .right⟩,
  ⟨0, .zero, .blank, .left, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
