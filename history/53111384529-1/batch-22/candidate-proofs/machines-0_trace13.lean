import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨4, .blank, .one, .right, .left⟩,
  ⟨5, .blank, .zero, .stay, .stay⟩,
  ⟨4, .one, .blank, .right, .left⟩,
  ⟨2, .one, .zero, .stay, .right⟩,
  ⟨2, .blank, .blank, .stay, .left⟩,
  ⟨4, .zero, .zero, .right, .right⟩,
  ⟨6, .one, .zero, .stay, .stay⟩,
  ⟨3, .blank, .one, .right, .stay⟩,
  ⟨0, .zero, .blank, .left, .stay⟩,
  ⟨1, .one, .blank, .left, .stay⟩,
  ⟨2, .zero, .zero, .left, .stay⟩,
  ⟨4, .one, .blank, .right, .right⟩,
  ⟨4, .zero, .blank, .stay, .stay⟩,
  ⟨0, .zero, .one, .stay, .left⟩,
  ⟨4, .blank, .one, .right, .stay⟩,
  ⟨6, .zero, .zero, .right, .right⟩,
  ⟨6, .blank, .blank, .left, .stay⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨4, .one, .blank, .right, .left⟩,
  ⟨4, .one, .zero, .stay, .right⟩,
  ⟨4, .zero, .one, .stay, .left⟩,
  ⟨2, .blank, .zero, .left, .left⟩,
  ⟨5, .one, .zero, .right, .stay⟩,
  ⟨0, .blank, .one, .right, .right⟩,
  ⟨6, .zero, .zero, .left, .right⟩,
  ⟨2, .one, .one, .left, .left⟩,
  ⟨1, .zero, .blank, .left, .stay⟩,
  ⟨3, .one, .blank, .stay, .right⟩,
  ⟨3, .blank, .zero, .left, .stay⟩,
  ⟨6, .blank, .one, .stay, .right⟩,
  ⟨0, .blank, .zero, .right, .stay⟩,
  ⟨5, .one, .zero, .left, .stay⟩,
  ⟨3, .zero, .zero, .left, .right⟩,
  ⟨0, .zero, .zero, .left, .right⟩,
  ⟨6, .one, .one, .right, .right⟩,
  ⟨0, .zero, .zero, .left, .right⟩,
  ⟨2, .blank, .zero, .stay, .left⟩,
  ⟨4, .blank, .one, .stay, .stay⟩,
  ⟨0, .zero, .blank, .stay, .stay⟩,
  ⟨6, .blank, .one, .left, .right⟩,
  ⟨0, .one, .zero, .left, .right⟩,
  ⟨1, .one, .blank, .left, .stay⟩,
  ⟨3, .blank, .one, .stay, .right⟩,
  ⟨4, .zero, .one, .left, .right⟩,
  ⟨6, .one, .blank, .left, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
