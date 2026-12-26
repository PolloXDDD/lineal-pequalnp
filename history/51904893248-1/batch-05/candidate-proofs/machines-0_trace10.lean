import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨0, .one, .blank, .right, .stay⟩,
  ⟨4, .blank, .zero, .left, .stay⟩,
  ⟨5, .blank, .zero, .stay, .left⟩,
  ⟨5, .blank, .zero, .left, .left⟩,
  ⟨2, .one, .one, .stay, .left⟩,
  ⟨0, .zero, .blank, .left, .left⟩,
  ⟨2, .zero, .zero, .stay, .left⟩,
  ⟨4, .one, .one, .stay, .right⟩,
  ⟨6, .blank, .blank, .right, .stay⟩,
  ⟨4, .one, .zero, .stay, .left⟩,
  ⟨6, .zero, .zero, .left, .stay⟩,
  ⟨3, .blank, .one, .stay, .stay⟩,
  ⟨2, .zero, .zero, .stay, .stay⟩,
  ⟨0, .one, .zero, .stay, .right⟩,
  ⟨0, .one, .zero, .stay, .left⟩,
  ⟨4, .blank, .blank, .stay, .left⟩,
  ⟨5, .one, .blank, .stay, .left⟩,
  ⟨6, .zero, .one, .left, .stay⟩,
  ⟨4, .one, .zero, .stay, .stay⟩,
  ⟨3, .one, .blank, .stay, .left⟩,
  ⟨6, .zero, .zero, .left, .right⟩,
  ⟨2, .one, .blank, .right, .stay⟩,
  ⟨6, .blank, .one, .stay, .left⟩,
  ⟨6, .one, .zero, .right, .right⟩,
  ⟨0, .blank, .zero, .left, .right⟩,
  ⟨0, .one, .one, .stay, .stay⟩,
  ⟨1, .blank, .one, .left, .left⟩,
  ⟨6, .one, .zero, .stay, .left⟩,
  ⟨6, .zero, .one, .right, .stay⟩,
  ⟨6, .one, .one, .left, .left⟩,
  ⟨1, .zero, .blank, .stay, .right⟩,
  ⟨6, .blank, .zero, .stay, .right⟩,
  ⟨0, .one, .zero, .right, .stay⟩,
  ⟨1, .blank, .one, .stay, .stay⟩,
  ⟨3, .blank, .zero, .left, .right⟩,
  ⟨1, .one, .one, .right, .stay⟩,
  ⟨3, .zero, .blank, .left, .right⟩,
  ⟨3, .one, .zero, .stay, .stay⟩,
  ⟨2, .blank, .zero, .stay, .right⟩,
  ⟨0, .one, .one, .stay, .left⟩,
  ⟨4, .zero, .zero, .right, .stay⟩,
  ⟨3, .blank, .one, .left, .right⟩,
  ⟨6, .blank, .zero, .left, .left⟩,
  ⟨4, .blank, .zero, .left, .right⟩,
  ⟨4, .blank, .zero, .left, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
