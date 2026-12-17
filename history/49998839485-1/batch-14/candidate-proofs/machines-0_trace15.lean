import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨6, .blank, .zero, .left, .left⟩,
  ⟨1, .one, .one, .stay, .left⟩,
  ⟨6, .one, .one, .right, .right⟩,
  ⟨1, .blank, .zero, .stay, .stay⟩,
  ⟨2, .one, .zero, .stay, .left⟩,
  ⟨3, .blank, .blank, .stay, .right⟩,
  ⟨0, .one, .zero, .right, .left⟩,
  ⟨4, .one, .one, .left, .stay⟩,
  ⟨6, .zero, .one, .stay, .stay⟩,
  ⟨3, .blank, .zero, .right, .stay⟩,
  ⟨2, .blank, .zero, .left, .stay⟩,
  ⟨6, .one, .zero, .stay, .right⟩,
  ⟨1, .zero, .blank, .right, .stay⟩,
  ⟨4, .zero, .blank, .left, .right⟩,
  ⟨5, .blank, .one, .stay, .stay⟩,
  ⟨5, .one, .one, .left, .stay⟩,
  ⟨5, .blank, .blank, .right, .stay⟩,
  ⟨5, .zero, .zero, .right, .left⟩,
  ⟨0, .blank, .one, .left, .right⟩,
  ⟨0, .zero, .zero, .left, .stay⟩,
  ⟨2, .blank, .blank, .right, .right⟩,
  ⟨4, .zero, .one, .right, .left⟩,
  ⟨5, .one, .one, .right, .left⟩,
  ⟨4, .blank, .blank, .stay, .right⟩,
  ⟨4, .one, .zero, .stay, .left⟩,
  ⟨4, .blank, .one, .stay, .right⟩,
  ⟨1, .blank, .zero, .left, .left⟩,
  ⟨1, .blank, .one, .left, .left⟩,
  ⟨2, .zero, .zero, .left, .stay⟩,
  ⟨2, .one, .one, .left, .left⟩,
  ⟨1, .blank, .zero, .right, .left⟩,
  ⟨6, .blank, .zero, .right, .stay⟩,
  ⟨6, .one, .blank, .stay, .right⟩,
  ⟨5, .blank, .blank, .left, .left⟩,
  ⟨6, .blank, .zero, .left, .left⟩,
  ⟨3, .zero, .zero, .right, .stay⟩,
  ⟨1, .one, .one, .stay, .stay⟩,
  ⟨4, .blank, .zero, .left, .left⟩,
  ⟨0, .blank, .one, .right, .left⟩,
  ⟨0, .blank, .one, .right, .right⟩,
  ⟨0, .blank, .one, .right, .stay⟩,
  ⟨1, .one, .one, .left, .left⟩,
  ⟨2, .one, .zero, .left, .right⟩,
  ⟨3, .one, .one, .stay, .stay⟩,
  ⟨1, .one, .zero, .stay, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
