import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨5, .zero, .blank, .left, .stay⟩,
  ⟨3, .one, .zero, .stay, .left⟩,
  ⟨3, .blank, .blank, .stay, .left⟩,
  ⟨5, .one, .one, .stay, .right⟩,
  ⟨0, .one, .zero, .stay, .left⟩,
  ⟨3, .blank, .zero, .right, .stay⟩,
  ⟨1, .blank, .blank, .right, .right⟩,
  ⟨5, .zero, .one, .left, .right⟩,
  ⟨4, .one, .one, .right, .right⟩,
  ⟨4, .zero, .one, .stay, .right⟩,
  ⟨6, .zero, .blank, .right, .left⟩,
  ⟨4, .zero, .zero, .right, .right⟩,
  ⟨0, .zero, .one, .left, .right⟩,
  ⟨6, .blank, .zero, .right, .left⟩,
  ⟨0, .one, .blank, .right, .right⟩,
  ⟨5, .one, .blank, .stay, .left⟩,
  ⟨1, .zero, .zero, .left, .right⟩,
  ⟨3, .blank, .zero, .left, .stay⟩,
  ⟨3, .one, .one, .right, .stay⟩,
  ⟨1, .zero, .zero, .right, .right⟩,
  ⟨4, .zero, .blank, .right, .stay⟩,
  ⟨1, .one, .one, .right, .left⟩,
  ⟨5, .one, .one, .stay, .left⟩,
  ⟨1, .one, .blank, .right, .stay⟩,
  ⟨6, .zero, .zero, .right, .left⟩,
  ⟨6, .blank, .one, .left, .left⟩,
  ⟨4, .zero, .one, .stay, .left⟩,
  ⟨5, .zero, .zero, .right, .left⟩,
  ⟨2, .one, .zero, .right, .right⟩,
  ⟨4, .zero, .zero, .stay, .stay⟩,
  ⟨3, .zero, .one, .stay, .stay⟩,
  ⟨1, .zero, .blank, .stay, .stay⟩,
  ⟨4, .zero, .zero, .left, .stay⟩,
  ⟨6, .one, .blank, .stay, .right⟩,
  ⟨5, .one, .blank, .right, .left⟩,
  ⟨6, .one, .blank, .stay, .left⟩,
  ⟨2, .blank, .blank, .stay, .left⟩,
  ⟨2, .zero, .zero, .left, .right⟩,
  ⟨2, .blank, .one, .left, .stay⟩,
  ⟨0, .blank, .zero, .stay, .left⟩,
  ⟨4, .blank, .one, .right, .left⟩,
  ⟨3, .one, .blank, .stay, .stay⟩,
  ⟨4, .blank, .blank, .right, .left⟩,
  ⟨6, .zero, .zero, .stay, .stay⟩,
  ⟨4, .zero, .one, .left, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
