import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨5, .zero, .blank, .left, .left⟩,
  ⟨5, .one, .one, .left, .stay⟩,
  ⟨1, .one, .zero, .right, .right⟩,
  ⟨6, .zero, .one, .left, .left⟩,
  ⟨4, .zero, .blank, .left, .right⟩,
  ⟨4, .blank, .one, .right, .right⟩,
  ⟨4, .one, .zero, .stay, .right⟩,
  ⟨4, .blank, .blank, .stay, .right⟩,
  ⟨1, .zero, .blank, .stay, .left⟩,
  ⟨5, .one, .zero, .right, .stay⟩,
  ⟨6, .zero, .one, .left, .right⟩,
  ⟨4, .blank, .zero, .left, .stay⟩,
  ⟨2, .zero, .blank, .left, .stay⟩,
  ⟨2, .blank, .one, .left, .right⟩,
  ⟨5, .zero, .one, .left, .right⟩,
  ⟨2, .blank, .one, .left, .stay⟩,
  ⟨6, .zero, .blank, .stay, .left⟩,
  ⟨1, .blank, .one, .left, .left⟩,
  ⟨4, .zero, .blank, .left, .right⟩,
  ⟨4, .blank, .blank, .stay, .stay⟩,
  ⟨2, .zero, .zero, .stay, .left⟩,
  ⟨0, .one, .zero, .left, .left⟩,
  ⟨6, .one, .blank, .stay, .left⟩,
  ⟨0, .one, .blank, .left, .left⟩,
  ⟨4, .blank, .zero, .left, .stay⟩,
  ⟨3, .blank, .one, .stay, .right⟩,
  ⟨5, .blank, .one, .stay, .left⟩,
  ⟨2, .zero, .one, .stay, .stay⟩,
  ⟨3, .zero, .blank, .left, .stay⟩,
  ⟨2, .zero, .one, .left, .left⟩,
  ⟨0, .blank, .zero, .stay, .right⟩,
  ⟨3, .one, .blank, .left, .left⟩,
  ⟨5, .one, .zero, .stay, .stay⟩,
  ⟨0, .one, .one, .stay, .stay⟩,
  ⟨3, .one, .blank, .right, .right⟩,
  ⟨5, .zero, .blank, .stay, .right⟩,
  ⟨5, .zero, .blank, .stay, .stay⟩,
  ⟨5, .one, .one, .stay, .right⟩,
  ⟨3, .blank, .blank, .left, .stay⟩,
  ⟨5, .zero, .zero, .stay, .left⟩,
  ⟨5, .zero, .blank, .left, .right⟩,
  ⟨1, .blank, .zero, .right, .right⟩,
  ⟨5, .zero, .blank, .left, .stay⟩,
  ⟨6, .zero, .one, .left, .stay⟩,
  ⟨6, .blank, .zero, .stay, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
