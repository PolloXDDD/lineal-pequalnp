import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨0, .zero, .blank, .left, .stay⟩,
  ⟨3, .zero, .blank, .stay, .left⟩,
  ⟨3, .one, .zero, .stay, .left⟩,
  ⟨6, .one, .zero, .stay, .left⟩,
  ⟨1, .blank, .blank, .right, .right⟩,
  ⟨3, .blank, .one, .left, .right⟩,
  ⟨5, .blank, .blank, .right, .left⟩,
  ⟨0, .one, .one, .left, .stay⟩,
  ⟨4, .zero, .one, .stay, .stay⟩,
  ⟨4, .blank, .zero, .stay, .left⟩,
  ⟨2, .zero, .zero, .left, .right⟩,
  ⟨4, .zero, .zero, .right, .left⟩,
  ⟨3, .blank, .zero, .stay, .stay⟩,
  ⟨3, .one, .zero, .stay, .right⟩,
  ⟨5, .blank, .one, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .stay⟩,
  ⟨5, .zero, .zero, .stay, .stay⟩,
  ⟨4, .blank, .one, .left, .left⟩,
  ⟨4, .blank, .one, .stay, .left⟩,
  ⟨5, .blank, .one, .stay, .left⟩,
  ⟨1, .zero, .one, .left, .left⟩,
  ⟨0, .zero, .one, .left, .right⟩,
  ⟨5, .zero, .one, .left, .left⟩,
  ⟨1, .zero, .one, .stay, .left⟩,
  ⟨5, .blank, .one, .left, .stay⟩,
  ⟨6, .blank, .one, .stay, .right⟩,
  ⟨4, .zero, .blank, .left, .stay⟩,
  ⟨3, .blank, .blank, .right, .right⟩,
  ⟨1, .one, .zero, .left, .left⟩,
  ⟨4, .one, .zero, .left, .stay⟩,
  ⟨5, .one, .one, .stay, .stay⟩,
  ⟨1, .blank, .one, .left, .left⟩,
  ⟨6, .one, .one, .stay, .left⟩,
  ⟨2, .one, .one, .left, .stay⟩,
  ⟨5, .one, .blank, .left, .left⟩,
  ⟨3, .one, .blank, .stay, .left⟩,
  ⟨2, .blank, .zero, .stay, .stay⟩,
  ⟨1, .one, .blank, .right, .right⟩,
  ⟨4, .blank, .zero, .right, .stay⟩,
  ⟨6, .one, .zero, .left, .right⟩,
  ⟨1, .zero, .zero, .left, .stay⟩,
  ⟨2, .one, .zero, .right, .right⟩,
  ⟨5, .zero, .zero, .left, .stay⟩,
  ⟨6, .blank, .blank, .right, .stay⟩,
  ⟨2, .blank, .one, .left, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
