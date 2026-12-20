import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨6, .one, .blank, .right, .left⟩,
  ⟨2, .one, .blank, .left, .stay⟩,
  ⟨3, .blank, .blank, .right, .left⟩,
  ⟨1, .zero, .blank, .stay, .stay⟩,
  ⟨5, .blank, .blank, .left, .right⟩,
  ⟨6, .one, .one, .left, .left⟩,
  ⟨1, .blank, .zero, .right, .right⟩,
  ⟨2, .blank, .one, .left, .right⟩,
  ⟨4, .blank, .one, .stay, .left⟩,
  ⟨5, .zero, .one, .left, .right⟩,
  ⟨6, .blank, .blank, .stay, .right⟩,
  ⟨2, .one, .one, .stay, .left⟩,
  ⟨4, .blank, .zero, .stay, .stay⟩,
  ⟨5, .one, .zero, .left, .stay⟩,
  ⟨1, .zero, .zero, .stay, .stay⟩,
  ⟨6, .zero, .one, .left, .left⟩,
  ⟨6, .blank, .one, .right, .left⟩,
  ⟨5, .blank, .zero, .left, .left⟩,
  ⟨4, .blank, .zero, .left, .right⟩,
  ⟨6, .blank, .zero, .right, .right⟩,
  ⟨0, .one, .zero, .stay, .stay⟩,
  ⟨5, .one, .zero, .left, .right⟩,
  ⟨2, .blank, .zero, .right, .stay⟩,
  ⟨1, .zero, .one, .stay, .right⟩,
  ⟨5, .blank, .blank, .stay, .left⟩,
  ⟨5, .one, .blank, .right, .right⟩,
  ⟨4, .blank, .blank, .left, .stay⟩,
  ⟨6, .blank, .blank, .left, .stay⟩,
  ⟨6, .one, .blank, .stay, .stay⟩,
  ⟨2, .one, .zero, .right, .right⟩,
  ⟨5, .one, .one, .left, .right⟩,
  ⟨2, .zero, .blank, .stay, .left⟩,
  ⟨2, .blank, .zero, .stay, .right⟩,
  ⟨5, .blank, .one, .right, .right⟩,
  ⟨4, .one, .blank, .stay, .right⟩,
  ⟨4, .zero, .blank, .stay, .right⟩,
  ⟨2, .zero, .blank, .stay, .left⟩,
  ⟨5, .blank, .one, .right, .stay⟩,
  ⟨0, .blank, .zero, .right, .stay⟩,
  ⟨6, .zero, .blank, .stay, .left⟩,
  ⟨3, .one, .blank, .right, .stay⟩,
  ⟨1, .one, .zero, .stay, .stay⟩,
  ⟨1, .blank, .blank, .right, .left⟩,
  ⟨4, .one, .one, .left, .right⟩,
  ⟨0, .zero, .zero, .left, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
