import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨4, .blank, .zero, .stay, .left⟩,
  ⟨4, .zero, .one, .right, .right⟩,
  ⟨5, .zero, .zero, .stay, .left⟩,
  ⟨2, .one, .zero, .stay, .stay⟩,
  ⟨0, .blank, .blank, .right, .right⟩,
  ⟨0, .one, .one, .right, .left⟩,
  ⟨4, .blank, .blank, .stay, .left⟩,
  ⟨3, .zero, .one, .left, .left⟩,
  ⟨0, .blank, .blank, .stay, .left⟩,
  ⟨1, .one, .one, .stay, .left⟩,
  ⟨5, .blank, .one, .right, .left⟩,
  ⟨4, .one, .zero, .right, .stay⟩,
  ⟨2, .zero, .zero, .stay, .left⟩,
  ⟨1, .zero, .blank, .left, .right⟩,
  ⟨4, .one, .zero, .left, .left⟩,
  ⟨6, .zero, .one, .right, .stay⟩,
  ⟨3, .zero, .one, .right, .left⟩,
  ⟨1, .one, .one, .right, .right⟩,
  ⟨1, .blank, .blank, .stay, .left⟩,
  ⟨4, .zero, .one, .stay, .right⟩,
  ⟨0, .one, .one, .stay, .stay⟩,
  ⟨0, .one, .zero, .right, .left⟩,
  ⟨6, .one, .zero, .stay, .stay⟩,
  ⟨5, .one, .one, .left, .left⟩,
  ⟨1, .one, .zero, .right, .stay⟩,
  ⟨5, .blank, .one, .right, .left⟩,
  ⟨6, .blank, .zero, .stay, .right⟩,
  ⟨0, .blank, .one, .stay, .right⟩,
  ⟨0, .zero, .one, .stay, .right⟩,
  ⟨2, .zero, .blank, .left, .right⟩,
  ⟨4, .one, .zero, .stay, .stay⟩,
  ⟨2, .blank, .blank, .stay, .right⟩,
  ⟨0, .blank, .zero, .right, .right⟩,
  ⟨0, .blank, .blank, .stay, .right⟩,
  ⟨2, .zero, .zero, .stay, .right⟩,
  ⟨6, .one, .blank, .right, .left⟩,
  ⟨0, .zero, .blank, .stay, .right⟩,
  ⟨0, .one, .one, .left, .stay⟩,
  ⟨5, .blank, .one, .stay, .right⟩,
  ⟨2, .blank, .blank, .left, .right⟩,
  ⟨6, .zero, .zero, .left, .left⟩,
  ⟨0, .one, .zero, .right, .left⟩,
  ⟨5, .zero, .one, .left, .right⟩,
  ⟨2, .zero, .blank, .right, .stay⟩,
  ⟨1, .one, .one, .stay, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
