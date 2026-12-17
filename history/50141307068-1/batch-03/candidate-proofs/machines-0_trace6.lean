import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨6, .zero, .blank, .left, .left⟩,
  ⟨1, .zero, .blank, .left, .left⟩,
  ⟨3, .zero, .zero, .stay, .right⟩,
  ⟨6, .one, .zero, .stay, .right⟩,
  ⟨2, .zero, .one, .right, .stay⟩,
  ⟨6, .one, .one, .stay, .right⟩,
  ⟨3, .zero, .one, .right, .right⟩,
  ⟨5, .one, .zero, .right, .left⟩,
  ⟨6, .zero, .zero, .stay, .right⟩,
  ⟨3, .one, .blank, .right, .stay⟩,
  ⟨5, .zero, .zero, .left, .stay⟩,
  ⟨3, .zero, .zero, .left, .left⟩,
  ⟨2, .one, .zero, .right, .left⟩,
  ⟨4, .blank, .blank, .right, .right⟩,
  ⟨2, .one, .zero, .right, .right⟩,
  ⟨4, .zero, .zero, .stay, .stay⟩,
  ⟨4, .zero, .one, .right, .left⟩,
  ⟨0, .one, .blank, .stay, .left⟩,
  ⟨1, .one, .one, .stay, .right⟩,
  ⟨2, .zero, .blank, .left, .stay⟩,
  ⟨1, .zero, .one, .left, .left⟩,
  ⟨6, .blank, .blank, .stay, .left⟩,
  ⟨3, .one, .zero, .stay, .left⟩,
  ⟨0, .zero, .blank, .left, .right⟩,
  ⟨5, .blank, .zero, .left, .right⟩,
  ⟨4, .one, .blank, .left, .left⟩,
  ⟨1, .blank, .blank, .stay, .stay⟩,
  ⟨1, .blank, .zero, .left, .stay⟩,
  ⟨2, .blank, .blank, .left, .left⟩,
  ⟨2, .blank, .one, .left, .right⟩,
  ⟨2, .one, .one, .right, .stay⟩,
  ⟨3, .blank, .zero, .stay, .stay⟩,
  ⟨2, .one, .zero, .stay, .right⟩,
  ⟨4, .blank, .blank, .right, .right⟩,
  ⟨3, .zero, .zero, .right, .right⟩,
  ⟨5, .zero, .one, .left, .stay⟩,
  ⟨1, .zero, .zero, .stay, .right⟩,
  ⟨4, .one, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .right⟩,
  ⟨6, .zero, .blank, .left, .right⟩,
  ⟨6, .blank, .one, .left, .stay⟩,
  ⟨0, .zero, .one, .left, .left⟩,
  ⟨2, .one, .blank, .stay, .left⟩,
  ⟨4, .one, .blank, .right, .left⟩,
  ⟨6, .blank, .zero, .stay, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
