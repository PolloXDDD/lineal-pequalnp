import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨2, .blank, .one, .stay, .left⟩,
  ⟨0, .zero, .one, .left, .stay⟩,
  ⟨0, .zero, .zero, .right, .right⟩,
  ⟨1, .blank, .blank, .right, .left⟩,
  ⟨2, .blank, .blank, .right, .stay⟩,
  ⟨2, .zero, .blank, .right, .stay⟩,
  ⟨1, .blank, .zero, .left, .stay⟩,
  ⟨6, .one, .one, .right, .left⟩,
  ⟨2, .one, .one, .right, .stay⟩,
  ⟨1, .blank, .one, .stay, .stay⟩,
  ⟨0, .blank, .zero, .left, .left⟩,
  ⟨3, .one, .blank, .stay, .left⟩,
  ⟨3, .blank, .one, .left, .stay⟩,
  ⟨2, .one, .one, .left, .left⟩,
  ⟨5, .zero, .one, .right, .left⟩,
  ⟨6, .zero, .one, .left, .left⟩,
  ⟨3, .one, .blank, .left, .left⟩,
  ⟨4, .zero, .one, .right, .stay⟩,
  ⟨3, .blank, .one, .left, .stay⟩,
  ⟨2, .blank, .zero, .right, .stay⟩,
  ⟨2, .zero, .zero, .stay, .right⟩,
  ⟨1, .blank, .zero, .left, .left⟩,
  ⟨0, .one, .one, .stay, .stay⟩,
  ⟨2, .zero, .zero, .right, .stay⟩,
  ⟨0, .zero, .zero, .stay, .stay⟩,
  ⟨1, .blank, .blank, .stay, .stay⟩,
  ⟨6, .blank, .zero, .stay, .stay⟩,
  ⟨3, .blank, .zero, .stay, .right⟩,
  ⟨6, .one, .blank, .stay, .left⟩,
  ⟨0, .one, .one, .left, .stay⟩,
  ⟨3, .zero, .blank, .right, .stay⟩,
  ⟨3, .blank, .one, .left, .left⟩,
  ⟨6, .zero, .blank, .left, .left⟩,
  ⟨4, .zero, .blank, .stay, .right⟩,
  ⟨5, .zero, .blank, .stay, .stay⟩,
  ⟨0, .one, .blank, .stay, .left⟩,
  ⟨5, .one, .blank, .stay, .left⟩,
  ⟨4, .one, .zero, .stay, .right⟩,
  ⟨0, .one, .one, .right, .stay⟩,
  ⟨0, .one, .zero, .stay, .right⟩,
  ⟨4, .zero, .zero, .left, .left⟩,
  ⟨0, .blank, .blank, .left, .left⟩,
  ⟨2, .blank, .blank, .stay, .right⟩,
  ⟨1, .blank, .blank, .right, .right⟩,
  ⟨4, .one, .one, .right, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
