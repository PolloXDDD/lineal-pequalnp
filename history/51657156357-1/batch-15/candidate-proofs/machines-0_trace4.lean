import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨0, .one, .one, .right, .right⟩,
  ⟨6, .zero, .blank, .stay, .left⟩,
  ⟨4, .zero, .blank, .stay, .stay⟩,
  ⟨1, .zero, .one, .right, .stay⟩,
  ⟨2, .zero, .blank, .stay, .right⟩,
  ⟨4, .zero, .one, .stay, .right⟩,
  ⟨3, .zero, .one, .stay, .right⟩,
  ⟨0, .zero, .one, .left, .left⟩,
  ⟨3, .one, .blank, .left, .stay⟩,
  ⟨3, .one, .zero, .right, .stay⟩,
  ⟨0, .zero, .blank, .left, .right⟩,
  ⟨2, .blank, .zero, .right, .left⟩,
  ⟨0, .one, .one, .stay, .right⟩,
  ⟨4, .blank, .one, .left, .right⟩,
  ⟨2, .one, .one, .stay, .left⟩,
  ⟨6, .zero, .zero, .stay, .right⟩,
  ⟨4, .zero, .one, .stay, .right⟩,
  ⟨5, .blank, .zero, .right, .stay⟩,
  ⟨3, .one, .one, .right, .right⟩,
  ⟨4, .zero, .zero, .right, .stay⟩,
  ⟨6, .blank, .blank, .left, .left⟩,
  ⟨6, .zero, .one, .right, .stay⟩,
  ⟨0, .one, .zero, .left, .stay⟩,
  ⟨3, .one, .zero, .right, .stay⟩,
  ⟨3, .one, .one, .right, .stay⟩,
  ⟨0, .zero, .zero, .stay, .stay⟩,
  ⟨6, .one, .one, .stay, .left⟩,
  ⟨5, .blank, .one, .right, .right⟩,
  ⟨3, .one, .blank, .left, .stay⟩,
  ⟨1, .zero, .zero, .stay, .left⟩,
  ⟨4, .blank, .one, .right, .left⟩,
  ⟨6, .one, .one, .right, .stay⟩,
  ⟨2, .one, .blank, .stay, .right⟩,
  ⟨3, .blank, .blank, .right, .right⟩,
  ⟨2, .blank, .zero, .right, .left⟩,
  ⟨1, .one, .zero, .stay, .left⟩,
  ⟨0, .blank, .one, .left, .stay⟩,
  ⟨4, .one, .zero, .left, .stay⟩,
  ⟨1, .zero, .blank, .right, .stay⟩,
  ⟨4, .blank, .blank, .right, .stay⟩,
  ⟨0, .zero, .zero, .right, .left⟩,
  ⟨4, .zero, .blank, .right, .right⟩,
  ⟨2, .zero, .zero, .right, .stay⟩,
  ⟨2, .blank, .zero, .right, .stay⟩,
  ⟨0, .blank, .zero, .stay, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
