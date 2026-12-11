import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨3, .zero, .blank, .stay, .left⟩,
  ⟨3, .one, .zero, .stay, .stay⟩,
  ⟨1, .zero, .one, .left, .left⟩,
  ⟨2, .one, .blank, .stay, .left⟩,
  ⟨6, .one, .blank, .right, .right⟩,
  ⟨2, .zero, .one, .right, .stay⟩,
  ⟨1, .blank, .zero, .left, .right⟩,
  ⟨3, .blank, .zero, .stay, .left⟩,
  ⟨4, .zero, .zero, .right, .right⟩,
  ⟨5, .zero, .one, .stay, .left⟩,
  ⟨5, .zero, .blank, .stay, .stay⟩,
  ⟨1, .one, .blank, .stay, .right⟩,
  ⟨1, .blank, .blank, .right, .left⟩,
  ⟨1, .zero, .zero, .stay, .right⟩,
  ⟨6, .blank, .blank, .left, .left⟩,
  ⟨4, .blank, .one, .left, .right⟩,
  ⟨0, .zero, .zero, .left, .stay⟩,
  ⟨2, .one, .zero, .stay, .right⟩,
  ⟨3, .one, .blank, .right, .stay⟩,
  ⟨5, .blank, .zero, .left, .right⟩,
  ⟨4, .zero, .blank, .right, .left⟩,
  ⟨2, .one, .blank, .stay, .stay⟩,
  ⟨2, .blank, .one, .stay, .left⟩,
  ⟨4, .blank, .blank, .right, .stay⟩,
  ⟨5, .blank, .one, .right, .left⟩,
  ⟨2, .zero, .zero, .left, .left⟩,
  ⟨0, .one, .blank, .left, .stay⟩,
  ⟨1, .zero, .one, .left, .stay⟩,
  ⟨0, .blank, .blank, .right, .stay⟩,
  ⟨2, .one, .zero, .right, .left⟩,
  ⟨0, .one, .one, .right, .left⟩,
  ⟨1, .zero, .blank, .left, .stay⟩,
  ⟨0, .one, .one, .stay, .stay⟩,
  ⟨3, .one, .one, .right, .stay⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨4, .zero, .zero, .right, .left⟩,
  ⟨1, .one, .one, .right, .left⟩,
  ⟨6, .blank, .zero, .stay, .right⟩,
  ⟨3, .one, .zero, .left, .left⟩,
  ⟨1, .blank, .blank, .right, .right⟩,
  ⟨3, .zero, .zero, .left, .stay⟩,
  ⟨4, .blank, .one, .left, .right⟩,
  ⟨4, .blank, .blank, .right, .right⟩,
  ⟨1, .zero, .one, .right, .left⟩,
  ⟨0, .zero, .zero, .stay, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
