import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨4, .zero, .zero, .right, .left⟩,
  ⟨2, .zero, .zero, .right, .stay⟩,
  ⟨3, .one, .one, .stay, .stay⟩,
  ⟨4, .zero, .zero, .left, .left⟩,
  ⟨5, .zero, .one, .left, .left⟩,
  ⟨3, .blank, .blank, .right, .right⟩,
  ⟨0, .zero, .blank, .right, .left⟩,
  ⟨6, .blank, .one, .left, .stay⟩,
  ⟨6, .zero, .blank, .stay, .stay⟩,
  ⟨1, .blank, .blank, .stay, .right⟩,
  ⟨4, .zero, .zero, .stay, .stay⟩,
  ⟨4, .blank, .zero, .left, .right⟩,
  ⟨2, .blank, .zero, .stay, .left⟩,
  ⟨6, .one, .one, .stay, .stay⟩,
  ⟨4, .one, .one, .left, .left⟩,
  ⟨6, .blank, .one, .right, .right⟩,
  ⟨3, .blank, .zero, .left, .right⟩,
  ⟨3, .zero, .zero, .left, .left⟩,
  ⟨2, .zero, .blank, .right, .right⟩,
  ⟨3, .blank, .one, .left, .left⟩,
  ⟨5, .one, .blank, .right, .stay⟩,
  ⟨3, .zero, .zero, .right, .left⟩,
  ⟨0, .zero, .blank, .stay, .left⟩,
  ⟨2, .blank, .zero, .left, .stay⟩,
  ⟨6, .blank, .zero, .stay, .right⟩,
  ⟨4, .one, .one, .stay, .left⟩,
  ⟨3, .one, .zero, .right, .right⟩,
  ⟨5, .zero, .one, .left, .left⟩,
  ⟨5, .blank, .zero, .stay, .right⟩,
  ⟨4, .blank, .blank, .right, .stay⟩,
  ⟨4, .one, .zero, .stay, .right⟩,
  ⟨4, .blank, .zero, .right, .stay⟩,
  ⟨0, .blank, .one, .left, .stay⟩,
  ⟨3, .zero, .zero, .right, .left⟩,
  ⟨2, .blank, .one, .stay, .left⟩,
  ⟨3, .blank, .zero, .stay, .stay⟩,
  ⟨5, .blank, .blank, .left, .stay⟩,
  ⟨1, .one, .zero, .right, .left⟩,
  ⟨2, .one, .one, .left, .stay⟩,
  ⟨5, .zero, .zero, .stay, .left⟩,
  ⟨0, .one, .blank, .stay, .right⟩,
  ⟨0, .zero, .zero, .right, .left⟩,
  ⟨6, .blank, .blank, .stay, .right⟩,
  ⟨5, .one, .blank, .stay, .right⟩,
  ⟨1, .one, .blank, .stay, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
