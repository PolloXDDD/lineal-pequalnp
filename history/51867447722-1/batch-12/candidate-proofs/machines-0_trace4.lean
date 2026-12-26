import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨0, .blank, .zero, .stay, .left⟩,
  ⟨3, .zero, .blank, .stay, .right⟩,
  ⟨6, .zero, .one, .stay, .left⟩,
  ⟨1, .one, .zero, .stay, .stay⟩,
  ⟨5, .zero, .blank, .stay, .left⟩,
  ⟨3, .zero, .one, .stay, .stay⟩,
  ⟨1, .blank, .blank, .right, .stay⟩,
  ⟨2, .one, .one, .stay, .left⟩,
  ⟨5, .zero, .blank, .left, .right⟩,
  ⟨4, .blank, .one, .right, .left⟩,
  ⟨0, .one, .zero, .left, .left⟩,
  ⟨1, .one, .blank, .left, .stay⟩,
  ⟨2, .zero, .zero, .left, .right⟩,
  ⟨3, .one, .one, .stay, .right⟩,
  ⟨0, .zero, .zero, .stay, .left⟩,
  ⟨1, .one, .blank, .right, .right⟩,
  ⟨1, .zero, .one, .left, .right⟩,
  ⟨3, .zero, .zero, .stay, .left⟩,
  ⟨5, .one, .zero, .stay, .stay⟩,
  ⟨6, .one, .one, .stay, .left⟩,
  ⟨1, .zero, .zero, .stay, .stay⟩,
  ⟨2, .one, .one, .right, .stay⟩,
  ⟨1, .one, .blank, .stay, .stay⟩,
  ⟨4, .one, .blank, .stay, .stay⟩,
  ⟨2, .blank, .zero, .stay, .stay⟩,
  ⟨0, .one, .blank, .right, .stay⟩,
  ⟨2, .one, .one, .stay, .left⟩,
  ⟨0, .zero, .one, .right, .stay⟩,
  ⟨3, .blank, .blank, .right, .left⟩,
  ⟨6, .zero, .one, .left, .left⟩,
  ⟨2, .blank, .blank, .left, .right⟩,
  ⟨1, .zero, .zero, .left, .stay⟩,
  ⟨0, .zero, .one, .stay, .right⟩,
  ⟨1, .one, .blank, .stay, .stay⟩,
  ⟨4, .zero, .blank, .stay, .left⟩,
  ⟨2, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .blank, .right, .right⟩,
  ⟨4, .zero, .zero, .right, .left⟩,
  ⟨2, .blank, .one, .stay, .left⟩,
  ⟨4, .zero, .one, .right, .right⟩,
  ⟨3, .one, .one, .left, .left⟩,
  ⟨5, .zero, .one, .left, .stay⟩,
  ⟨0, .zero, .blank, .left, .left⟩,
  ⟨5, .zero, .one, .stay, .left⟩,
  ⟨0, .zero, .zero, .stay, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
