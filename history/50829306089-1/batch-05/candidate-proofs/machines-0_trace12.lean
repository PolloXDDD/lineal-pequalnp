import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨0, .blank, .zero, .left, .stay⟩,
  ⟨4, .blank, .blank, .stay, .right⟩,
  ⟨6, .blank, .one, .right, .stay⟩,
  ⟨3, .blank, .zero, .right, .left⟩,
  ⟨4, .one, .zero, .left, .right⟩,
  ⟨6, .one, .blank, .right, .stay⟩,
  ⟨0, .blank, .zero, .left, .right⟩,
  ⟨6, .blank, .blank, .stay, .right⟩,
  ⟨1, .zero, .zero, .stay, .right⟩,
  ⟨0, .zero, .zero, .left, .stay⟩,
  ⟨4, .blank, .blank, .right, .right⟩,
  ⟨4, .zero, .blank, .left, .left⟩,
  ⟨2, .one, .zero, .right, .stay⟩,
  ⟨2, .blank, .zero, .right, .stay⟩,
  ⟨4, .one, .one, .right, .left⟩,
  ⟨2, .one, .blank, .left, .left⟩,
  ⟨6, .zero, .zero, .left, .left⟩,
  ⟨3, .one, .zero, .right, .stay⟩,
  ⟨0, .blank, .zero, .left, .left⟩,
  ⟨4, .one, .one, .stay, .left⟩,
  ⟨0, .blank, .zero, .left, .right⟩,
  ⟨1, .blank, .zero, .right, .left⟩,
  ⟨4, .zero, .one, .right, .left⟩,
  ⟨3, .zero, .blank, .stay, .right⟩,
  ⟨0, .zero, .one, .right, .stay⟩,
  ⟨1, .blank, .blank, .right, .left⟩,
  ⟨0, .one, .zero, .right, .left⟩,
  ⟨5, .blank, .zero, .stay, .left⟩,
  ⟨3, .zero, .zero, .stay, .left⟩,
  ⟨6, .blank, .one, .stay, .right⟩,
  ⟨2, .zero, .blank, .stay, .left⟩,
  ⟨0, .one, .one, .right, .left⟩,
  ⟨6, .zero, .zero, .left, .right⟩,
  ⟨4, .blank, .blank, .stay, .stay⟩,
  ⟨1, .one, .zero, .right, .right⟩,
  ⟨3, .zero, .one, .stay, .right⟩,
  ⟨0, .one, .zero, .stay, .left⟩,
  ⟨0, .one, .one, .right, .left⟩,
  ⟨4, .one, .blank, .stay, .right⟩,
  ⟨4, .one, .one, .right, .stay⟩,
  ⟨3, .one, .one, .stay, .stay⟩,
  ⟨5, .one, .one, .stay, .stay⟩,
  ⟨3, .one, .one, .left, .left⟩,
  ⟨0, .one, .one, .left, .right⟩,
  ⟨0, .zero, .one, .right, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
