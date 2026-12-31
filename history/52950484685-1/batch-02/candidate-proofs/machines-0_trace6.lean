import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨0, .blank, .blank, .right, .right⟩,
  ⟨4, .zero, .zero, .left, .stay⟩,
  ⟨0, .one, .one, .stay, .left⟩,
  ⟨4, .blank, .one, .stay, .stay⟩,
  ⟨4, .zero, .blank, .stay, .left⟩,
  ⟨2, .one, .one, .left, .stay⟩,
  ⟨4, .blank, .blank, .stay, .right⟩,
  ⟨5, .zero, .blank, .right, .left⟩,
  ⟨1, .one, .one, .stay, .left⟩,
  ⟨2, .one, .zero, .stay, .left⟩,
  ⟨2, .zero, .zero, .stay, .left⟩,
  ⟨2, .one, .zero, .right, .right⟩,
  ⟨6, .one, .one, .left, .left⟩,
  ⟨5, .blank, .blank, .left, .right⟩,
  ⟨5, .zero, .zero, .stay, .stay⟩,
  ⟨4, .blank, .blank, .left, .left⟩,
  ⟨6, .zero, .blank, .left, .left⟩,
  ⟨5, .zero, .one, .stay, .stay⟩,
  ⟨4, .one, .blank, .left, .right⟩,
  ⟨3, .one, .zero, .stay, .stay⟩,
  ⟨1, .zero, .zero, .right, .right⟩,
  ⟨1, .blank, .zero, .stay, .stay⟩,
  ⟨4, .blank, .zero, .stay, .left⟩,
  ⟨5, .zero, .zero, .right, .right⟩,
  ⟨6, .zero, .one, .left, .stay⟩,
  ⟨3, .one, .one, .right, .right⟩,
  ⟨6, .zero, .blank, .stay, .stay⟩,
  ⟨6, .blank, .blank, .left, .left⟩,
  ⟨6, .blank, .one, .left, .right⟩,
  ⟨2, .blank, .one, .right, .stay⟩,
  ⟨2, .one, .zero, .left, .stay⟩,
  ⟨6, .zero, .one, .stay, .left⟩,
  ⟨0, .zero, .zero, .stay, .right⟩,
  ⟨5, .blank, .blank, .right, .stay⟩,
  ⟨4, .zero, .blank, .right, .right⟩,
  ⟨5, .zero, .one, .left, .right⟩,
  ⟨3, .zero, .zero, .right, .left⟩,
  ⟨5, .one, .zero, .stay, .stay⟩,
  ⟨3, .zero, .one, .right, .right⟩,
  ⟨5, .blank, .zero, .right, .stay⟩,
  ⟨3, .blank, .one, .right, .stay⟩,
  ⟨3, .zero, .zero, .stay, .stay⟩,
  ⟨3, .zero, .zero, .stay, .left⟩,
  ⟨3, .zero, .one, .stay, .right⟩,
  ⟨1, .zero, .zero, .stay, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
