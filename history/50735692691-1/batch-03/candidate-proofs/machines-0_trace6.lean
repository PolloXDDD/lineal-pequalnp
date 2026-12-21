import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨1, .zero, .zero, .stay, .left⟩,
  ⟨5, .blank, .one, .left, .right⟩,
  ⟨1, .blank, .one, .stay, .stay⟩,
  ⟨3, .blank, .zero, .left, .right⟩,
  ⟨6, .zero, .zero, .right, .stay⟩,
  ⟨6, .blank, .blank, .right, .right⟩,
  ⟨1, .zero, .one, .stay, .stay⟩,
  ⟨1, .zero, .zero, .stay, .stay⟩,
  ⟨6, .blank, .blank, .left, .left⟩,
  ⟨6, .zero, .zero, .left, .left⟩,
  ⟨6, .zero, .blank, .stay, .left⟩,
  ⟨1, .zero, .one, .stay, .right⟩,
  ⟨4, .zero, .blank, .right, .stay⟩,
  ⟨0, .zero, .zero, .stay, .stay⟩,
  ⟨0, .blank, .one, .right, .left⟩,
  ⟨6, .one, .blank, .left, .stay⟩,
  ⟨1, .one, .zero, .stay, .stay⟩,
  ⟨1, .blank, .zero, .left, .stay⟩,
  ⟨5, .blank, .one, .stay, .right⟩,
  ⟨1, .blank, .one, .left, .left⟩,
  ⟨4, .zero, .blank, .stay, .left⟩,
  ⟨3, .blank, .blank, .left, .right⟩,
  ⟨6, .blank, .one, .stay, .stay⟩,
  ⟨6, .one, .zero, .left, .stay⟩,
  ⟨2, .one, .zero, .right, .left⟩,
  ⟨0, .one, .one, .right, .right⟩,
  ⟨5, .blank, .blank, .right, .stay⟩,
  ⟨0, .blank, .blank, .right, .left⟩,
  ⟨3, .one, .zero, .stay, .right⟩,
  ⟨6, .one, .zero, .right, .stay⟩,
  ⟨6, .one, .blank, .stay, .left⟩,
  ⟨4, .blank, .one, .left, .right⟩,
  ⟨2, .blank, .one, .stay, .stay⟩,
  ⟨5, .zero, .one, .left, .left⟩,
  ⟨4, .blank, .blank, .left, .left⟩,
  ⟨4, .blank, .blank, .left, .left⟩,
  ⟨5, .zero, .blank, .left, .left⟩,
  ⟨4, .zero, .one, .left, .stay⟩,
  ⟨4, .blank, .blank, .stay, .left⟩,
  ⟨6, .zero, .one, .left, .stay⟩,
  ⟨6, .blank, .zero, .right, .right⟩,
  ⟨0, .blank, .zero, .stay, .right⟩,
  ⟨2, .zero, .zero, .left, .stay⟩,
  ⟨4, .blank, .zero, .stay, .left⟩,
  ⟨6, .blank, .blank, .right, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
