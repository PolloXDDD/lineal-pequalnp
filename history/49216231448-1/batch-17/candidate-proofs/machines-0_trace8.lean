import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨6, .blank, .zero, .left, .right⟩,
  ⟨6, .one, .blank, .stay, .stay⟩,
  ⟨6, .blank, .blank, .right, .right⟩,
  ⟨6, .zero, .blank, .stay, .left⟩,
  ⟨3, .zero, .blank, .stay, .stay⟩,
  ⟨0, .blank, .one, .left, .right⟩,
  ⟨1, .blank, .one, .left, .stay⟩,
  ⟨4, .blank, .one, .left, .left⟩,
  ⟨3, .blank, .blank, .right, .stay⟩,
  ⟨1, .one, .one, .stay, .left⟩,
  ⟨6, .one, .zero, .right, .stay⟩,
  ⟨3, .blank, .blank, .left, .stay⟩,
  ⟨0, .blank, .one, .right, .right⟩,
  ⟨4, .zero, .zero, .stay, .left⟩,
  ⟨3, .one, .one, .left, .right⟩,
  ⟨1, .one, .blank, .stay, .left⟩,
  ⟨3, .zero, .zero, .left, .left⟩,
  ⟨5, .blank, .one, .left, .stay⟩,
  ⟨6, .zero, .zero, .stay, .left⟩,
  ⟨4, .blank, .one, .left, .right⟩,
  ⟨2, .zero, .zero, .stay, .right⟩,
  ⟨0, .zero, .zero, .right, .right⟩,
  ⟨2, .zero, .one, .left, .right⟩,
  ⟨1, .one, .zero, .left, .stay⟩,
  ⟨2, .zero, .blank, .stay, .stay⟩,
  ⟨2, .zero, .one, .right, .stay⟩,
  ⟨1, .blank, .blank, .left, .right⟩,
  ⟨1, .blank, .blank, .right, .left⟩,
  ⟨4, .one, .blank, .right, .stay⟩,
  ⟨3, .zero, .one, .left, .left⟩,
  ⟨5, .blank, .blank, .stay, .right⟩,
  ⟨3, .zero, .blank, .left, .left⟩,
  ⟨3, .zero, .zero, .stay, .stay⟩,
  ⟨0, .zero, .one, .stay, .stay⟩,
  ⟨2, .one, .one, .right, .stay⟩,
  ⟨2, .zero, .one, .left, .left⟩,
  ⟨4, .zero, .zero, .stay, .left⟩,
  ⟨0, .blank, .one, .right, .left⟩,
  ⟨4, .blank, .blank, .stay, .right⟩,
  ⟨4, .zero, .one, .stay, .right⟩,
  ⟨4, .zero, .one, .stay, .right⟩,
  ⟨5, .one, .zero, .right, .stay⟩,
  ⟨4, .blank, .blank, .right, .left⟩,
  ⟨3, .blank, .blank, .left, .stay⟩,
  ⟨2, .zero, .one, .left, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
