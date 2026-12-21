import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨6, .blank, .blank, .stay, .stay⟩,
  ⟨2, .one, .zero, .left, .left⟩,
  ⟨6, .one, .blank, .right, .right⟩,
  ⟨4, .one, .zero, .left, .stay⟩,
  ⟨3, .blank, .zero, .right, .stay⟩,
  ⟨6, .zero, .blank, .right, .stay⟩,
  ⟨4, .zero, .zero, .right, .left⟩,
  ⟨0, .one, .zero, .stay, .left⟩,
  ⟨2, .one, .blank, .stay, .right⟩,
  ⟨2, .one, .zero, .left, .left⟩,
  ⟨2, .one, .blank, .left, .left⟩,
  ⟨6, .zero, .one, .left, .right⟩,
  ⟨6, .one, .zero, .left, .left⟩,
  ⟨2, .zero, .blank, .left, .right⟩,
  ⟨5, .one, .one, .right, .left⟩,
  ⟨6, .zero, .one, .stay, .right⟩,
  ⟨3, .blank, .one, .stay, .left⟩,
  ⟨4, .zero, .zero, .stay, .right⟩,
  ⟨1, .blank, .one, .stay, .stay⟩,
  ⟨3, .blank, .zero, .right, .right⟩,
  ⟨6, .zero, .zero, .left, .right⟩,
  ⟨5, .zero, .blank, .right, .stay⟩,
  ⟨1, .one, .blank, .stay, .stay⟩,
  ⟨0, .one, .one, .stay, .left⟩,
  ⟨4, .zero, .blank, .left, .right⟩,
  ⟨5, .one, .zero, .right, .right⟩,
  ⟨1, .zero, .blank, .right, .right⟩,
  ⟨1, .zero, .one, .stay, .right⟩,
  ⟨1, .blank, .one, .right, .left⟩,
  ⟨2, .blank, .blank, .right, .left⟩,
  ⟨5, .zero, .zero, .stay, .stay⟩,
  ⟨1, .blank, .one, .stay, .stay⟩,
  ⟨4, .zero, .one, .left, .left⟩,
  ⟨3, .blank, .one, .stay, .stay⟩,
  ⟨1, .one, .blank, .left, .right⟩,
  ⟨2, .blank, .zero, .stay, .right⟩,
  ⟨5, .one, .blank, .right, .left⟩,
  ⟨5, .blank, .zero, .stay, .right⟩,
  ⟨5, .one, .zero, .right, .stay⟩,
  ⟨6, .zero, .one, .right, .left⟩,
  ⟨1, .zero, .blank, .left, .stay⟩,
  ⟨0, .blank, .zero, .stay, .stay⟩,
  ⟨4, .blank, .zero, .right, .right⟩,
  ⟨5, .blank, .blank, .left, .stay⟩,
  ⟨4, .zero, .zero, .stay, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
