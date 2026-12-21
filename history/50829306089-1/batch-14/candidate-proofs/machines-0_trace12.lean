import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨0, .one, .blank, .left, .stay⟩,
  ⟨1, .one, .zero, .left, .stay⟩,
  ⟨4, .one, .zero, .left, .stay⟩,
  ⟨4, .one, .one, .stay, .right⟩,
  ⟨3, .one, .blank, .right, .right⟩,
  ⟨0, .blank, .blank, .left, .stay⟩,
  ⟨0, .zero, .zero, .stay, .stay⟩,
  ⟨1, .zero, .blank, .stay, .right⟩,
  ⟨2, .zero, .blank, .stay, .left⟩,
  ⟨2, .blank, .one, .right, .stay⟩,
  ⟨3, .one, .blank, .stay, .right⟩,
  ⟨4, .zero, .blank, .right, .stay⟩,
  ⟨1, .zero, .one, .left, .stay⟩,
  ⟨6, .one, .blank, .right, .right⟩,
  ⟨6, .zero, .blank, .right, .left⟩,
  ⟨2, .zero, .one, .left, .right⟩,
  ⟨3, .blank, .one, .stay, .left⟩,
  ⟨1, .one, .zero, .right, .stay⟩,
  ⟨4, .zero, .zero, .left, .stay⟩,
  ⟨0, .one, .blank, .right, .left⟩,
  ⟨5, .blank, .one, .stay, .left⟩,
  ⟨6, .one, .zero, .stay, .left⟩,
  ⟨2, .zero, .one, .left, .right⟩,
  ⟨0, .zero, .one, .stay, .stay⟩,
  ⟨0, .zero, .one, .stay, .stay⟩,
  ⟨0, .blank, .blank, .stay, .left⟩,
  ⟨2, .blank, .zero, .stay, .left⟩,
  ⟨5, .blank, .one, .stay, .left⟩,
  ⟨3, .one, .blank, .right, .stay⟩,
  ⟨4, .blank, .one, .left, .stay⟩,
  ⟨6, .one, .one, .stay, .stay⟩,
  ⟨1, .zero, .zero, .left, .left⟩,
  ⟨6, .one, .one, .stay, .left⟩,
  ⟨4, .one, .zero, .stay, .stay⟩,
  ⟨0, .blank, .zero, .left, .left⟩,
  ⟨6, .one, .zero, .stay, .left⟩,
  ⟨1, .zero, .zero, .left, .stay⟩,
  ⟨6, .zero, .one, .right, .left⟩,
  ⟨4, .one, .one, .left, .right⟩,
  ⟨4, .blank, .zero, .left, .stay⟩,
  ⟨0, .one, .one, .right, .right⟩,
  ⟨6, .one, .zero, .stay, .stay⟩,
  ⟨2, .one, .zero, .right, .stay⟩,
  ⟨5, .blank, .zero, .right, .right⟩,
  ⟨1, .one, .blank, .stay, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
