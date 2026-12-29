import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨6, .one, .blank, .right, .stay⟩,
  ⟨2, .blank, .one, .stay, .left⟩,
  ⟨6, .one, .blank, .left, .left⟩,
  ⟨5, .blank, .one, .stay, .right⟩,
  ⟨3, .blank, .one, .left, .right⟩,
  ⟨0, .blank, .zero, .right, .stay⟩,
  ⟨2, .zero, .zero, .stay, .stay⟩,
  ⟨4, .blank, .zero, .left, .stay⟩,
  ⟨4, .one, .one, .stay, .stay⟩,
  ⟨6, .one, .zero, .left, .left⟩,
  ⟨0, .blank, .blank, .right, .left⟩,
  ⟨4, .zero, .zero, .stay, .right⟩,
  ⟨6, .zero, .zero, .right, .stay⟩,
  ⟨1, .zero, .blank, .stay, .left⟩,
  ⟨1, .one, .one, .left, .right⟩,
  ⟨4, .one, .one, .right, .left⟩,
  ⟨4, .one, .blank, .stay, .stay⟩,
  ⟨1, .blank, .blank, .right, .left⟩,
  ⟨4, .blank, .blank, .left, .left⟩,
  ⟨1, .zero, .blank, .right, .right⟩,
  ⟨1, .zero, .zero, .stay, .stay⟩,
  ⟨6, .zero, .blank, .right, .left⟩,
  ⟨2, .zero, .zero, .stay, .left⟩,
  ⟨1, .one, .one, .stay, .right⟩,
  ⟨0, .one, .blank, .left, .left⟩,
  ⟨6, .zero, .zero, .stay, .right⟩,
  ⟨3, .blank, .blank, .right, .stay⟩,
  ⟨2, .one, .blank, .stay, .stay⟩,
  ⟨4, .one, .one, .right, .left⟩,
  ⟨5, .zero, .zero, .stay, .stay⟩,
  ⟨1, .one, .blank, .left, .right⟩,
  ⟨3, .blank, .zero, .right, .stay⟩,
  ⟨3, .zero, .zero, .right, .stay⟩,
  ⟨3, .zero, .zero, .right, .right⟩,
  ⟨4, .blank, .one, .right, .right⟩,
  ⟨6, .blank, .zero, .left, .left⟩,
  ⟨2, .one, .one, .stay, .right⟩,
  ⟨6, .zero, .blank, .right, .stay⟩,
  ⟨2, .zero, .zero, .stay, .left⟩,
  ⟨3, .zero, .blank, .right, .stay⟩,
  ⟨1, .one, .zero, .stay, .right⟩,
  ⟨1, .blank, .one, .stay, .right⟩,
  ⟨0, .blank, .blank, .right, .right⟩,
  ⟨6, .one, .one, .right, .left⟩,
  ⟨4, .one, .one, .left, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
