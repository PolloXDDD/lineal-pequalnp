import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨5, .one, .blank, .left, .left⟩,
  ⟨5, .one, .one, .left, .right⟩,
  ⟨2, .blank, .zero, .stay, .stay⟩,
  ⟨1, .blank, .zero, .left, .left⟩,
  ⟨1, .blank, .blank, .right, .stay⟩,
  ⟨6, .zero, .blank, .left, .right⟩,
  ⟨1, .zero, .one, .left, .right⟩,
  ⟨6, .zero, .blank, .left, .right⟩,
  ⟨2, .one, .zero, .stay, .stay⟩,
  ⟨3, .zero, .blank, .right, .right⟩,
  ⟨2, .blank, .zero, .left, .left⟩,
  ⟨5, .blank, .zero, .stay, .left⟩,
  ⟨2, .blank, .blank, .stay, .left⟩,
  ⟨4, .blank, .one, .left, .right⟩,
  ⟨5, .one, .one, .right, .stay⟩,
  ⟨5, .blank, .blank, .stay, .left⟩,
  ⟨0, .zero, .zero, .stay, .right⟩,
  ⟨4, .zero, .one, .stay, .stay⟩,
  ⟨6, .zero, .blank, .right, .right⟩,
  ⟨1, .blank, .blank, .left, .stay⟩,
  ⟨0, .one, .blank, .right, .left⟩,
  ⟨4, .blank, .blank, .stay, .stay⟩,
  ⟨3, .one, .zero, .stay, .left⟩,
  ⟨6, .blank, .blank, .stay, .stay⟩,
  ⟨2, .zero, .one, .stay, .left⟩,
  ⟨2, .one, .one, .stay, .right⟩,
  ⟨0, .zero, .one, .right, .right⟩,
  ⟨6, .blank, .blank, .right, .right⟩,
  ⟨4, .one, .blank, .right, .right⟩,
  ⟨5, .blank, .zero, .left, .left⟩,
  ⟨0, .blank, .blank, .right, .stay⟩,
  ⟨0, .blank, .one, .stay, .left⟩,
  ⟨0, .zero, .zero, .stay, .left⟩,
  ⟨0, .blank, .zero, .stay, .left⟩,
  ⟨4, .blank, .zero, .stay, .left⟩,
  ⟨2, .one, .one, .left, .left⟩,
  ⟨0, .one, .zero, .stay, .left⟩,
  ⟨2, .one, .zero, .stay, .right⟩,
  ⟨3, .zero, .blank, .left, .right⟩,
  ⟨0, .zero, .zero, .right, .left⟩,
  ⟨2, .zero, .zero, .left, .stay⟩,
  ⟨6, .zero, .zero, .stay, .right⟩,
  ⟨2, .one, .zero, .right, .stay⟩,
  ⟨0, .zero, .zero, .right, .stay⟩,
  ⟨0, .one, .one, .stay, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
