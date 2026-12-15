import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨2, .zero, .zero, .left, .right⟩,
  ⟨0, .blank, .one, .left, .left⟩,
  ⟨4, .one, .one, .stay, .left⟩,
  ⟨5, .one, .one, .left, .right⟩,
  ⟨0, .zero, .blank, .left, .left⟩,
  ⟨6, .one, .zero, .stay, .left⟩,
  ⟨3, .blank, .zero, .left, .stay⟩,
  ⟨2, .blank, .zero, .left, .right⟩,
  ⟨4, .blank, .one, .left, .left⟩,
  ⟨2, .one, .blank, .right, .right⟩,
  ⟨2, .one, .one, .right, .right⟩,
  ⟨5, .zero, .one, .right, .left⟩,
  ⟨2, .zero, .blank, .stay, .right⟩,
  ⟨1, .zero, .zero, .left, .right⟩,
  ⟨0, .blank, .one, .left, .left⟩,
  ⟨2, .one, .one, .left, .stay⟩,
  ⟨6, .one, .one, .right, .left⟩,
  ⟨4, .one, .one, .left, .left⟩,
  ⟨0, .blank, .zero, .left, .right⟩,
  ⟨2, .blank, .blank, .left, .right⟩,
  ⟨5, .one, .one, .stay, .stay⟩,
  ⟨4, .blank, .blank, .right, .stay⟩,
  ⟨0, .one, .blank, .stay, .right⟩,
  ⟨4, .zero, .blank, .left, .right⟩,
  ⟨5, .zero, .blank, .stay, .left⟩,
  ⟨2, .zero, .zero, .right, .right⟩,
  ⟨1, .one, .zero, .right, .right⟩,
  ⟨4, .one, .blank, .right, .left⟩,
  ⟨6, .zero, .zero, .right, .right⟩,
  ⟨6, .blank, .zero, .right, .left⟩,
  ⟨1, .zero, .one, .stay, .stay⟩,
  ⟨1, .one, .one, .stay, .right⟩,
  ⟨5, .blank, .one, .stay, .left⟩,
  ⟨4, .blank, .one, .stay, .right⟩,
  ⟨3, .zero, .zero, .stay, .stay⟩,
  ⟨5, .blank, .blank, .left, .stay⟩,
  ⟨3, .blank, .zero, .right, .stay⟩,
  ⟨5, .zero, .blank, .right, .left⟩,
  ⟨0, .one, .zero, .right, .left⟩,
  ⟨2, .blank, .zero, .left, .stay⟩,
  ⟨2, .one, .one, .stay, .left⟩,
  ⟨2, .zero, .blank, .stay, .right⟩,
  ⟨3, .blank, .one, .left, .right⟩,
  ⟨4, .zero, .blank, .right, .stay⟩,
  ⟨2, .blank, .one, .stay, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
