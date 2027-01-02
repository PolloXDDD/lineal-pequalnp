import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨1, .blank, .zero, .left, .left⟩,
  ⟨4, .blank, .blank, .stay, .right⟩,
  ⟨4, .zero, .zero, .left, .left⟩,
  ⟨2, .zero, .blank, .stay, .stay⟩,
  ⟨4, .zero, .blank, .left, .left⟩,
  ⟨6, .zero, .blank, .stay, .right⟩,
  ⟨2, .zero, .one, .right, .stay⟩,
  ⟨5, .one, .one, .left, .right⟩,
  ⟨4, .one, .zero, .right, .right⟩,
  ⟨0, .zero, .zero, .stay, .left⟩,
  ⟨4, .one, .zero, .right, .stay⟩,
  ⟨5, .blank, .zero, .left, .right⟩,
  ⟨3, .blank, .zero, .left, .stay⟩,
  ⟨0, .blank, .blank, .right, .stay⟩,
  ⟨3, .blank, .blank, .right, .left⟩,
  ⟨1, .blank, .blank, .stay, .stay⟩,
  ⟨2, .blank, .zero, .left, .right⟩,
  ⟨2, .zero, .one, .left, .left⟩,
  ⟨1, .zero, .zero, .right, .stay⟩,
  ⟨4, .blank, .one, .left, .stay⟩,
  ⟨0, .blank, .zero, .stay, .left⟩,
  ⟨0, .blank, .one, .left, .left⟩,
  ⟨1, .blank, .zero, .stay, .left⟩,
  ⟨3, .zero, .one, .right, .right⟩,
  ⟨4, .blank, .zero, .stay, .left⟩,
  ⟨6, .zero, .blank, .stay, .right⟩,
  ⟨3, .blank, .zero, .left, .left⟩,
  ⟨2, .blank, .zero, .left, .stay⟩,
  ⟨3, .one, .blank, .right, .left⟩,
  ⟨2, .one, .zero, .stay, .left⟩,
  ⟨2, .blank, .one, .right, .stay⟩,
  ⟨3, .one, .one, .stay, .left⟩,
  ⟨6, .blank, .zero, .stay, .stay⟩,
  ⟨6, .blank, .one, .right, .left⟩,
  ⟨3, .zero, .zero, .left, .stay⟩,
  ⟨5, .blank, .blank, .right, .stay⟩,
  ⟨0, .blank, .blank, .stay, .stay⟩,
  ⟨1, .one, .zero, .stay, .stay⟩,
  ⟨2, .one, .zero, .right, .stay⟩,
  ⟨0, .blank, .one, .stay, .left⟩,
  ⟨0, .blank, .blank, .right, .right⟩,
  ⟨2, .one, .blank, .right, .left⟩,
  ⟨1, .zero, .blank, .left, .stay⟩,
  ⟨0, .one, .one, .stay, .stay⟩,
  ⟨0, .blank, .one, .right, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
