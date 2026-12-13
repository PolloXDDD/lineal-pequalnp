import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨0, .zero, .blank, .stay, .right⟩,
  ⟨1, .one, .one, .left, .right⟩,
  ⟨1, .one, .zero, .stay, .right⟩,
  ⟨5, .blank, .blank, .right, .left⟩,
  ⟨2, .blank, .blank, .left, .stay⟩,
  ⟨2, .blank, .one, .right, .stay⟩,
  ⟨4, .blank, .blank, .right, .left⟩,
  ⟨4, .zero, .zero, .left, .left⟩,
  ⟨0, .blank, .one, .stay, .stay⟩,
  ⟨6, .zero, .one, .left, .stay⟩,
  ⟨1, .blank, .blank, .stay, .left⟩,
  ⟨5, .one, .blank, .right, .stay⟩,
  ⟨6, .zero, .one, .right, .left⟩,
  ⟨4, .zero, .blank, .right, .right⟩,
  ⟨6, .one, .one, .left, .left⟩,
  ⟨3, .blank, .zero, .left, .right⟩,
  ⟨3, .one, .blank, .left, .stay⟩,
  ⟨3, .blank, .zero, .left, .stay⟩,
  ⟨4, .one, .blank, .stay, .stay⟩,
  ⟨4, .blank, .blank, .stay, .left⟩,
  ⟨4, .one, .zero, .stay, .stay⟩,
  ⟨5, .blank, .blank, .stay, .stay⟩,
  ⟨0, .one, .zero, .right, .stay⟩,
  ⟨4, .blank, .one, .left, .stay⟩,
  ⟨3, .zero, .zero, .left, .left⟩,
  ⟨4, .one, .one, .left, .left⟩,
  ⟨5, .zero, .zero, .left, .left⟩,
  ⟨5, .blank, .blank, .left, .stay⟩,
  ⟨3, .blank, .one, .right, .right⟩,
  ⟨6, .zero, .zero, .left, .left⟩,
  ⟨6, .blank, .one, .stay, .right⟩,
  ⟨6, .one, .blank, .stay, .right⟩,
  ⟨0, .one, .one, .left, .stay⟩,
  ⟨4, .blank, .zero, .stay, .left⟩,
  ⟨3, .blank, .one, .stay, .stay⟩,
  ⟨1, .blank, .zero, .stay, .right⟩,
  ⟨2, .zero, .blank, .right, .left⟩,
  ⟨4, .zero, .one, .stay, .stay⟩,
  ⟨1, .zero, .one, .right, .right⟩,
  ⟨1, .zero, .blank, .right, .left⟩,
  ⟨5, .zero, .zero, .left, .left⟩,
  ⟨3, .one, .one, .stay, .left⟩,
  ⟨5, .blank, .blank, .left, .left⟩,
  ⟨3, .blank, .one, .left, .stay⟩,
  ⟨3, .zero, .zero, .right, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
