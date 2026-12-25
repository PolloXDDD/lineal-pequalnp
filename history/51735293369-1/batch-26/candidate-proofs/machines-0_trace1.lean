import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨0, .blank, .one, .stay, .stay⟩,
  ⟨0, .blank, .zero, .right, .right⟩,
  ⟨6, .one, .zero, .stay, .left⟩,
  ⟨0, .zero, .one, .stay, .stay⟩,
  ⟨2, .blank, .blank, .stay, .stay⟩,
  ⟨6, .blank, .blank, .stay, .right⟩,
  ⟨6, .zero, .blank, .stay, .right⟩,
  ⟨3, .blank, .blank, .stay, .stay⟩,
  ⟨4, .blank, .one, .stay, .right⟩,
  ⟨6, .blank, .blank, .left, .right⟩,
  ⟨4, .blank, .zero, .stay, .stay⟩,
  ⟨5, .zero, .one, .left, .stay⟩,
  ⟨0, .one, .zero, .left, .right⟩,
  ⟨1, .zero, .zero, .right, .right⟩,
  ⟨1, .zero, .zero, .left, .left⟩,
  ⟨2, .blank, .zero, .left, .left⟩,
  ⟨3, .zero, .blank, .stay, .left⟩,
  ⟨4, .zero, .one, .stay, .right⟩,
  ⟨6, .blank, .blank, .left, .right⟩,
  ⟨2, .zero, .blank, .right, .right⟩,
  ⟨2, .one, .zero, .right, .stay⟩,
  ⟨5, .blank, .blank, .right, .stay⟩,
  ⟨3, .zero, .one, .stay, .stay⟩,
  ⟨6, .zero, .blank, .stay, .stay⟩,
  ⟨4, .blank, .blank, .right, .right⟩,
  ⟨5, .blank, .one, .left, .right⟩,
  ⟨3, .one, .zero, .left, .left⟩,
  ⟨3, .blank, .one, .right, .left⟩,
  ⟨1, .zero, .zero, .stay, .right⟩,
  ⟨6, .one, .zero, .right, .right⟩,
  ⟨2, .zero, .blank, .stay, .left⟩,
  ⟨3, .one, .blank, .left, .left⟩,
  ⟨0, .one, .blank, .left, .right⟩,
  ⟨6, .one, .one, .right, .right⟩,
  ⟨6, .zero, .one, .stay, .right⟩,
  ⟨4, .zero, .zero, .right, .stay⟩,
  ⟨4, .one, .zero, .stay, .stay⟩,
  ⟨4, .one, .one, .right, .right⟩,
  ⟨4, .blank, .blank, .stay, .left⟩,
  ⟨4, .one, .one, .left, .left⟩,
  ⟨4, .blank, .blank, .right, .stay⟩,
  ⟨5, .zero, .zero, .left, .left⟩,
  ⟨1, .zero, .zero, .left, .left⟩,
  ⟨1, .blank, .zero, .left, .stay⟩,
  ⟨0, .zero, .zero, .right, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
