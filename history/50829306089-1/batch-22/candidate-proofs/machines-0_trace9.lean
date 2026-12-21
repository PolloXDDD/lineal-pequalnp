import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨3, .zero, .one, .stay, .right⟩,
  ⟨4, .one, .zero, .left, .stay⟩,
  ⟨4, .blank, .blank, .stay, .stay⟩,
  ⟨2, .one, .zero, .left, .left⟩,
  ⟨2, .zero, .blank, .left, .stay⟩,
  ⟨2, .one, .zero, .left, .right⟩,
  ⟨3, .one, .blank, .left, .stay⟩,
  ⟨5, .blank, .one, .stay, .left⟩,
  ⟨2, .zero, .one, .right, .stay⟩,
  ⟨0, .blank, .one, .stay, .stay⟩,
  ⟨5, .blank, .one, .left, .left⟩,
  ⟨4, .blank, .blank, .stay, .stay⟩,
  ⟨5, .zero, .zero, .stay, .left⟩,
  ⟨3, .zero, .blank, .left, .left⟩,
  ⟨6, .zero, .blank, .stay, .left⟩,
  ⟨4, .zero, .zero, .right, .stay⟩,
  ⟨5, .zero, .blank, .left, .left⟩,
  ⟨0, .one, .one, .right, .stay⟩,
  ⟨5, .zero, .one, .left, .left⟩,
  ⟨6, .zero, .blank, .left, .right⟩,
  ⟨1, .one, .blank, .left, .left⟩,
  ⟨1, .zero, .one, .left, .stay⟩,
  ⟨5, .blank, .one, .right, .right⟩,
  ⟨0, .one, .blank, .right, .stay⟩,
  ⟨2, .one, .zero, .right, .right⟩,
  ⟨2, .blank, .zero, .right, .left⟩,
  ⟨3, .blank, .one, .right, .stay⟩,
  ⟨4, .zero, .one, .right, .right⟩,
  ⟨5, .blank, .zero, .left, .right⟩,
  ⟨3, .zero, .zero, .stay, .right⟩,
  ⟨4, .one, .one, .stay, .stay⟩,
  ⟨2, .zero, .blank, .stay, .right⟩,
  ⟨3, .one, .zero, .left, .stay⟩,
  ⟨6, .zero, .blank, .right, .right⟩,
  ⟨6, .blank, .one, .stay, .right⟩,
  ⟨5, .one, .zero, .stay, .stay⟩,
  ⟨1, .zero, .zero, .left, .right⟩,
  ⟨1, .zero, .blank, .left, .right⟩,
  ⟨1, .blank, .blank, .left, .left⟩,
  ⟨6, .zero, .zero, .stay, .stay⟩,
  ⟨1, .one, .blank, .left, .stay⟩,
  ⟨2, .blank, .one, .left, .stay⟩,
  ⟨0, .zero, .blank, .right, .stay⟩,
  ⟨3, .one, .zero, .left, .left⟩,
  ⟨4, .zero, .one, .right, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
