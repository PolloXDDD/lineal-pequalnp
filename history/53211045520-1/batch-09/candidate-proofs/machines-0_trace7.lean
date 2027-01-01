import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨6, .one, .zero, .stay, .right⟩,
  ⟨4, .blank, .one, .stay, .right⟩,
  ⟨4, .blank, .zero, .right, .right⟩,
  ⟨3, .blank, .blank, .right, .right⟩,
  ⟨6, .blank, .zero, .left, .left⟩,
  ⟨5, .zero, .zero, .right, .right⟩,
  ⟨3, .blank, .zero, .left, .stay⟩,
  ⟨6, .zero, .zero, .right, .right⟩,
  ⟨3, .blank, .blank, .stay, .left⟩,
  ⟨4, .blank, .zero, .right, .right⟩,
  ⟨4, .one, .blank, .left, .stay⟩,
  ⟨0, .zero, .zero, .right, .right⟩,
  ⟨5, .one, .zero, .stay, .left⟩,
  ⟨2, .one, .blank, .stay, .right⟩,
  ⟨3, .zero, .zero, .left, .stay⟩,
  ⟨0, .one, .one, .left, .stay⟩,
  ⟨5, .blank, .one, .left, .left⟩,
  ⟨3, .blank, .zero, .right, .right⟩,
  ⟨4, .one, .blank, .left, .right⟩,
  ⟨5, .blank, .blank, .left, .right⟩,
  ⟨3, .one, .zero, .right, .left⟩,
  ⟨2, .one, .one, .right, .left⟩,
  ⟨2, .one, .one, .right, .stay⟩,
  ⟨4, .one, .blank, .stay, .left⟩,
  ⟨2, .zero, .zero, .stay, .left⟩,
  ⟨4, .one, .zero, .left, .left⟩,
  ⟨2, .blank, .blank, .right, .stay⟩,
  ⟨1, .blank, .blank, .right, .right⟩,
  ⟨3, .blank, .blank, .left, .left⟩,
  ⟨3, .blank, .blank, .right, .right⟩,
  ⟨4, .zero, .blank, .left, .right⟩,
  ⟨6, .one, .blank, .left, .stay⟩,
  ⟨2, .blank, .blank, .stay, .stay⟩,
  ⟨1, .zero, .blank, .stay, .stay⟩,
  ⟨6, .blank, .blank, .right, .stay⟩,
  ⟨4, .one, .blank, .left, .right⟩,
  ⟨1, .zero, .blank, .right, .left⟩,
  ⟨2, .zero, .blank, .right, .stay⟩,
  ⟨5, .zero, .zero, .stay, .stay⟩,
  ⟨4, .blank, .blank, .stay, .left⟩,
  ⟨2, .one, .zero, .right, .right⟩,
  ⟨6, .zero, .blank, .right, .right⟩,
  ⟨5, .zero, .zero, .right, .right⟩,
  ⟨0, .blank, .zero, .stay, .left⟩,
  ⟨5, .blank, .zero, .left, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
