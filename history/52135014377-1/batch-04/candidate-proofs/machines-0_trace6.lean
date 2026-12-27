import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨0, .zero, .zero, .right, .left⟩,
  ⟨4, .zero, .one, .right, .right⟩,
  ⟨1, .zero, .zero, .left, .left⟩,
  ⟨6, .one, .blank, .left, .right⟩,
  ⟨0, .one, .zero, .right, .stay⟩,
  ⟨0, .one, .blank, .stay, .stay⟩,
  ⟨1, .one, .one, .stay, .stay⟩,
  ⟨1, .zero, .one, .stay, .right⟩,
  ⟨1, .zero, .one, .stay, .right⟩,
  ⟨4, .one, .zero, .left, .right⟩,
  ⟨3, .one, .zero, .stay, .right⟩,
  ⟨6, .blank, .blank, .stay, .stay⟩,
  ⟨3, .blank, .one, .right, .left⟩,
  ⟨1, .zero, .one, .right, .right⟩,
  ⟨6, .one, .blank, .right, .right⟩,
  ⟨1, .blank, .blank, .stay, .stay⟩,
  ⟨6, .blank, .zero, .right, .stay⟩,
  ⟨6, .zero, .blank, .right, .left⟩,
  ⟨5, .zero, .blank, .left, .left⟩,
  ⟨3, .one, .zero, .left, .stay⟩,
  ⟨3, .zero, .zero, .right, .right⟩,
  ⟨4, .zero, .blank, .left, .right⟩,
  ⟨3, .one, .one, .left, .stay⟩,
  ⟨0, .blank, .blank, .right, .left⟩,
  ⟨4, .one, .one, .right, .stay⟩,
  ⟨1, .blank, .zero, .left, .right⟩,
  ⟨4, .zero, .one, .stay, .stay⟩,
  ⟨4, .zero, .blank, .left, .left⟩,
  ⟨2, .zero, .one, .left, .left⟩,
  ⟨5, .zero, .zero, .stay, .left⟩,
  ⟨1, .zero, .blank, .right, .left⟩,
  ⟨1, .one, .blank, .right, .stay⟩,
  ⟨4, .zero, .zero, .right, .right⟩,
  ⟨4, .one, .blank, .right, .stay⟩,
  ⟨6, .one, .one, .right, .left⟩,
  ⟨0, .zero, .zero, .left, .stay⟩,
  ⟨3, .zero, .blank, .stay, .left⟩,
  ⟨6, .one, .zero, .right, .stay⟩,
  ⟨4, .blank, .one, .right, .stay⟩,
  ⟨4, .blank, .one, .stay, .left⟩,
  ⟨1, .blank, .blank, .left, .stay⟩,
  ⟨4, .blank, .blank, .right, .right⟩,
  ⟨2, .blank, .blank, .left, .stay⟩,
  ⟨0, .blank, .blank, .stay, .right⟩,
  ⟨6, .blank, .blank, .right, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
