import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨4, .blank, .one, .left, .left⟩,
  ⟨5, .one, .blank, .left, .stay⟩,
  ⟨1, .blank, .blank, .right, .left⟩,
  ⟨2, .zero, .one, .stay, .right⟩,
  ⟨5, .one, .zero, .stay, .left⟩,
  ⟨4, .blank, .blank, .stay, .left⟩,
  ⟨6, .one, .zero, .left, .stay⟩,
  ⟨4, .blank, .one, .stay, .left⟩,
  ⟨3, .blank, .one, .left, .stay⟩,
  ⟨3, .one, .one, .left, .left⟩,
  ⟨2, .zero, .one, .right, .stay⟩,
  ⟨1, .blank, .one, .stay, .right⟩,
  ⟨4, .zero, .blank, .left, .left⟩,
  ⟨4, .zero, .blank, .right, .right⟩,
  ⟨1, .blank, .zero, .right, .left⟩,
  ⟨3, .zero, .zero, .stay, .right⟩,
  ⟨4, .one, .one, .right, .stay⟩,
  ⟨1, .one, .zero, .stay, .left⟩,
  ⟨4, .zero, .one, .right, .stay⟩,
  ⟨4, .one, .zero, .left, .right⟩,
  ⟨0, .blank, .blank, .right, .stay⟩,
  ⟨1, .blank, .zero, .right, .left⟩,
  ⟨3, .zero, .zero, .stay, .left⟩,
  ⟨1, .one, .zero, .left, .stay⟩,
  ⟨1, .zero, .zero, .right, .stay⟩,
  ⟨0, .one, .zero, .stay, .left⟩,
  ⟨0, .one, .zero, .right, .right⟩,
  ⟨6, .zero, .one, .stay, .stay⟩,
  ⟨1, .blank, .zero, .right, .stay⟩,
  ⟨0, .one, .blank, .right, .right⟩,
  ⟨5, .blank, .one, .right, .stay⟩,
  ⟨0, .blank, .blank, .stay, .left⟩,
  ⟨3, .one, .one, .stay, .right⟩,
  ⟨0, .zero, .blank, .left, .left⟩,
  ⟨6, .blank, .one, .right, .left⟩,
  ⟨2, .zero, .one, .right, .stay⟩,
  ⟨1, .one, .blank, .left, .stay⟩,
  ⟨5, .blank, .zero, .left, .stay⟩,
  ⟨0, .one, .one, .stay, .right⟩,
  ⟨1, .zero, .blank, .left, .left⟩,
  ⟨2, .zero, .blank, .right, .stay⟩,
  ⟨4, .one, .one, .left, .stay⟩,
  ⟨6, .zero, .one, .right, .right⟩,
  ⟨0, .blank, .blank, .stay, .left⟩,
  ⟨0, .one, .one, .stay, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
