import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨5, .one, .blank, .stay, .left⟩,
  ⟨0, .zero, .zero, .stay, .stay⟩,
  ⟨2, .blank, .blank, .stay, .stay⟩,
  ⟨4, .blank, .blank, .stay, .stay⟩,
  ⟨2, .zero, .blank, .right, .right⟩,
  ⟨6, .blank, .blank, .stay, .right⟩,
  ⟨6, .zero, .blank, .right, .right⟩,
  ⟨2, .blank, .one, .left, .stay⟩,
  ⟨4, .blank, .blank, .right, .stay⟩,
  ⟨4, .one, .one, .left, .left⟩,
  ⟨1, .blank, .zero, .left, .right⟩,
  ⟨1, .blank, .one, .right, .left⟩,
  ⟨5, .zero, .one, .right, .right⟩,
  ⟨1, .zero, .one, .left, .left⟩,
  ⟨3, .blank, .blank, .stay, .right⟩,
  ⟨5, .one, .zero, .right, .stay⟩,
  ⟨6, .one, .zero, .left, .stay⟩,
  ⟨6, .zero, .zero, .right, .left⟩,
  ⟨6, .one, .zero, .right, .right⟩,
  ⟨3, .zero, .zero, .left, .stay⟩,
  ⟨5, .zero, .one, .stay, .stay⟩,
  ⟨6, .blank, .zero, .left, .left⟩,
  ⟨3, .blank, .blank, .stay, .stay⟩,
  ⟨3, .blank, .zero, .right, .left⟩,
  ⟨3, .zero, .one, .left, .right⟩,
  ⟨2, .zero, .blank, .left, .left⟩,
  ⟨6, .one, .one, .left, .left⟩,
  ⟨0, .one, .zero, .stay, .left⟩,
  ⟨1, .zero, .blank, .stay, .left⟩,
  ⟨0, .blank, .zero, .stay, .left⟩,
  ⟨4, .zero, .one, .left, .stay⟩,
  ⟨3, .zero, .one, .right, .left⟩,
  ⟨3, .blank, .zero, .stay, .right⟩,
  ⟨4, .zero, .one, .right, .left⟩,
  ⟨2, .blank, .blank, .right, .right⟩,
  ⟨4, .one, .blank, .stay, .stay⟩,
  ⟨3, .blank, .zero, .left, .left⟩,
  ⟨1, .one, .blank, .stay, .left⟩,
  ⟨0, .zero, .blank, .right, .right⟩,
  ⟨6, .one, .zero, .left, .left⟩,
  ⟨4, .one, .one, .right, .stay⟩,
  ⟨4, .one, .blank, .stay, .stay⟩,
  ⟨4, .one, .zero, .left, .right⟩,
  ⟨1, .zero, .zero, .right, .stay⟩,
  ⟨5, .one, .zero, .right, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
