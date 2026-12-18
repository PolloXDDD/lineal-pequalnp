import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨2, .blank, .blank, .stay, .right⟩,
  ⟨3, .blank, .zero, .stay, .left⟩,
  ⟨3, .blank, .blank, .right, .stay⟩,
  ⟨5, .one, .one, .left, .left⟩,
  ⟨0, .blank, .blank, .left, .left⟩,
  ⟨6, .zero, .blank, .stay, .stay⟩,
  ⟨1, .zero, .blank, .left, .stay⟩,
  ⟨3, .zero, .blank, .right, .left⟩,
  ⟨1, .blank, .one, .right, .stay⟩,
  ⟨2, .blank, .blank, .left, .right⟩,
  ⟨2, .zero, .zero, .stay, .stay⟩,
  ⟨5, .one, .one, .left, .right⟩,
  ⟨1, .zero, .one, .stay, .left⟩,
  ⟨4, .blank, .zero, .left, .stay⟩,
  ⟨5, .zero, .zero, .right, .right⟩,
  ⟨6, .blank, .one, .right, .stay⟩,
  ⟨0, .zero, .zero, .stay, .stay⟩,
  ⟨1, .zero, .one, .right, .stay⟩,
  ⟨6, .blank, .one, .left, .left⟩,
  ⟨0, .zero, .blank, .right, .right⟩,
  ⟨4, .blank, .blank, .left, .right⟩,
  ⟨2, .zero, .one, .right, .right⟩,
  ⟨6, .one, .one, .right, .left⟩,
  ⟨4, .zero, .one, .left, .stay⟩,
  ⟨2, .zero, .zero, .stay, .stay⟩,
  ⟨4, .zero, .blank, .right, .right⟩,
  ⟨2, .one, .one, .stay, .stay⟩,
  ⟨5, .zero, .zero, .stay, .stay⟩,
  ⟨6, .blank, .zero, .left, .left⟩,
  ⟨1, .blank, .zero, .stay, .stay⟩,
  ⟨2, .zero, .blank, .right, .right⟩,
  ⟨1, .one, .zero, .stay, .right⟩,
  ⟨6, .zero, .one, .left, .stay⟩,
  ⟨6, .zero, .zero, .stay, .left⟩,
  ⟨2, .blank, .blank, .left, .right⟩,
  ⟨0, .one, .one, .stay, .right⟩,
  ⟨4, .one, .blank, .left, .stay⟩,
  ⟨4, .zero, .zero, .stay, .left⟩,
  ⟨4, .blank, .one, .left, .right⟩,
  ⟨6, .zero, .blank, .left, .left⟩,
  ⟨3, .blank, .blank, .right, .stay⟩,
  ⟨6, .blank, .one, .stay, .right⟩,
  ⟨5, .one, .one, .left, .left⟩,
  ⟨6, .one, .zero, .stay, .stay⟩,
  ⟨2, .one, .one, .stay, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
