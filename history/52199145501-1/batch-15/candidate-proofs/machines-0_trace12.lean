import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨1, .zero, .zero, .right, .right⟩,
  ⟨6, .zero, .blank, .right, .stay⟩,
  ⟨1, .one, .zero, .stay, .left⟩,
  ⟨4, .blank, .blank, .stay, .left⟩,
  ⟨1, .zero, .zero, .stay, .stay⟩,
  ⟨6, .zero, .blank, .right, .right⟩,
  ⟨3, .one, .blank, .right, .stay⟩,
  ⟨2, .blank, .one, .left, .stay⟩,
  ⟨6, .one, .zero, .right, .stay⟩,
  ⟨2, .blank, .zero, .left, .right⟩,
  ⟨1, .blank, .zero, .stay, .stay⟩,
  ⟨2, .one, .one, .stay, .left⟩,
  ⟨6, .zero, .one, .stay, .left⟩,
  ⟨4, .zero, .zero, .stay, .stay⟩,
  ⟨0, .blank, .blank, .right, .right⟩,
  ⟨5, .blank, .one, .left, .right⟩,
  ⟨0, .zero, .zero, .left, .right⟩,
  ⟨2, .one, .blank, .left, .stay⟩,
  ⟨0, .one, .blank, .stay, .stay⟩,
  ⟨5, .zero, .blank, .right, .left⟩,
  ⟨6, .zero, .blank, .stay, .right⟩,
  ⟨3, .zero, .zero, .stay, .left⟩,
  ⟨5, .one, .blank, .stay, .left⟩,
  ⟨4, .zero, .one, .stay, .left⟩,
  ⟨4, .one, .one, .stay, .stay⟩,
  ⟨1, .one, .zero, .left, .right⟩,
  ⟨6, .one, .one, .left, .stay⟩,
  ⟨3, .one, .one, .left, .left⟩,
  ⟨2, .zero, .blank, .left, .right⟩,
  ⟨1, .one, .blank, .stay, .stay⟩,
  ⟨5, .one, .blank, .stay, .left⟩,
  ⟨4, .one, .zero, .stay, .left⟩,
  ⟨6, .one, .one, .stay, .right⟩,
  ⟨3, .blank, .blank, .right, .right⟩,
  ⟨6, .blank, .one, .stay, .left⟩,
  ⟨5, .blank, .zero, .left, .left⟩,
  ⟨4, .zero, .one, .left, .left⟩,
  ⟨3, .zero, .one, .stay, .stay⟩,
  ⟨6, .blank, .one, .stay, .left⟩,
  ⟨1, .zero, .one, .right, .left⟩,
  ⟨5, .one, .one, .left, .left⟩,
  ⟨3, .one, .zero, .stay, .left⟩,
  ⟨5, .blank, .one, .stay, .right⟩,
  ⟨3, .one, .one, .stay, .stay⟩,
  ⟨4, .blank, .zero, .stay, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
