import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨4, .zero, .one, .left, .left⟩,
  ⟨5, .one, .zero, .stay, .stay⟩,
  ⟨1, .one, .one, .right, .stay⟩,
  ⟨0, .one, .one, .left, .stay⟩,
  ⟨3, .zero, .blank, .stay, .stay⟩,
  ⟨4, .zero, .zero, .right, .left⟩,
  ⟨6, .blank, .zero, .stay, .right⟩,
  ⟨0, .zero, .one, .right, .left⟩,
  ⟨1, .one, .one, .left, .left⟩,
  ⟨1, .blank, .one, .left, .left⟩,
  ⟨4, .one, .zero, .right, .left⟩,
  ⟨5, .blank, .zero, .stay, .left⟩,
  ⟨3, .zero, .blank, .stay, .left⟩,
  ⟨5, .blank, .zero, .stay, .stay⟩,
  ⟨0, .one, .one, .left, .left⟩,
  ⟨3, .blank, .blank, .left, .right⟩,
  ⟨2, .blank, .blank, .right, .stay⟩,
  ⟨4, .blank, .zero, .right, .left⟩,
  ⟨4, .one, .one, .stay, .left⟩,
  ⟨0, .blank, .zero, .right, .left⟩,
  ⟨6, .one, .blank, .stay, .stay⟩,
  ⟨4, .zero, .zero, .left, .stay⟩,
  ⟨1, .one, .zero, .stay, .right⟩,
  ⟨3, .blank, .blank, .stay, .left⟩,
  ⟨4, .one, .blank, .stay, .left⟩,
  ⟨6, .blank, .blank, .left, .stay⟩,
  ⟨2, .zero, .one, .right, .right⟩,
  ⟨1, .blank, .blank, .left, .right⟩,
  ⟨0, .blank, .one, .stay, .right⟩,
  ⟨3, .zero, .blank, .right, .left⟩,
  ⟨4, .one, .zero, .stay, .stay⟩,
  ⟨4, .one, .blank, .stay, .stay⟩,
  ⟨6, .zero, .blank, .left, .stay⟩,
  ⟨5, .blank, .blank, .stay, .right⟩,
  ⟨1, .one, .blank, .right, .left⟩,
  ⟨1, .blank, .zero, .stay, .right⟩,
  ⟨6, .zero, .blank, .left, .left⟩,
  ⟨6, .one, .one, .stay, .right⟩,
  ⟨0, .zero, .zero, .right, .stay⟩,
  ⟨5, .zero, .one, .right, .stay⟩,
  ⟨3, .zero, .one, .stay, .right⟩,
  ⟨0, .zero, .blank, .right, .right⟩,
  ⟨1, .blank, .zero, .right, .stay⟩,
  ⟨1, .zero, .one, .right, .left⟩,
  ⟨2, .zero, .zero, .right, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
