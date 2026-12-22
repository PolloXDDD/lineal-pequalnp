import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨6, .one, .zero, .left, .left⟩,
  ⟨6, .one, .zero, .stay, .stay⟩,
  ⟨1, .blank, .blank, .left, .right⟩,
  ⟨5, .zero, .one, .right, .stay⟩,
  ⟨5, .blank, .one, .stay, .left⟩,
  ⟨0, .one, .zero, .right, .left⟩,
  ⟨3, .zero, .one, .left, .left⟩,
  ⟨1, .one, .zero, .right, .stay⟩,
  ⟨1, .blank, .zero, .left, .right⟩,
  ⟨6, .zero, .zero, .stay, .stay⟩,
  ⟨0, .one, .blank, .stay, .stay⟩,
  ⟨3, .blank, .one, .stay, .left⟩,
  ⟨2, .zero, .one, .stay, .right⟩,
  ⟨4, .one, .one, .stay, .stay⟩,
  ⟨2, .blank, .blank, .left, .left⟩,
  ⟨2, .zero, .zero, .right, .left⟩,
  ⟨2, .zero, .zero, .stay, .left⟩,
  ⟨1, .one, .zero, .right, .stay⟩,
  ⟨0, .zero, .one, .right, .left⟩,
  ⟨4, .zero, .zero, .left, .right⟩,
  ⟨5, .zero, .blank, .right, .stay⟩,
  ⟨2, .one, .zero, .right, .left⟩,
  ⟨5, .one, .zero, .left, .right⟩,
  ⟨2, .one, .one, .left, .right⟩,
  ⟨4, .zero, .zero, .stay, .right⟩,
  ⟨3, .zero, .blank, .stay, .right⟩,
  ⟨4, .blank, .zero, .left, .right⟩,
  ⟨3, .zero, .zero, .stay, .stay⟩,
  ⟨2, .one, .blank, .right, .stay⟩,
  ⟨0, .one, .blank, .right, .left⟩,
  ⟨0, .blank, .blank, .right, .right⟩,
  ⟨0, .zero, .zero, .stay, .stay⟩,
  ⟨0, .zero, .zero, .stay, .stay⟩,
  ⟨0, .one, .zero, .right, .left⟩,
  ⟨4, .blank, .zero, .left, .left⟩,
  ⟨1, .one, .zero, .left, .left⟩,
  ⟨3, .blank, .one, .stay, .stay⟩,
  ⟨5, .zero, .one, .left, .stay⟩,
  ⟨6, .blank, .blank, .left, .left⟩,
  ⟨1, .blank, .blank, .right, .right⟩,
  ⟨0, .one, .blank, .right, .stay⟩,
  ⟨6, .one, .one, .left, .right⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨6, .one, .zero, .right, .stay⟩,
  ⟨1, .zero, .zero, .left, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
