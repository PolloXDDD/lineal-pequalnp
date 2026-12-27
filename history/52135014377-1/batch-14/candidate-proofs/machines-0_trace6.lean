import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨5, .blank, .zero, .left, .right⟩,
  ⟨2, .zero, .one, .stay, .stay⟩,
  ⟨6, .zero, .blank, .left, .stay⟩,
  ⟨3, .one, .zero, .stay, .left⟩,
  ⟨3, .one, .blank, .left, .left⟩,
  ⟨2, .zero, .zero, .stay, .right⟩,
  ⟨2, .one, .blank, .right, .right⟩,
  ⟨0, .one, .one, .stay, .left⟩,
  ⟨6, .one, .blank, .stay, .left⟩,
  ⟨4, .one, .blank, .stay, .stay⟩,
  ⟨4, .zero, .zero, .left, .left⟩,
  ⟨3, .blank, .one, .left, .stay⟩,
  ⟨6, .zero, .one, .right, .stay⟩,
  ⟨6, .one, .blank, .left, .stay⟩,
  ⟨0, .blank, .one, .left, .stay⟩,
  ⟨6, .zero, .one, .stay, .right⟩,
  ⟨0, .blank, .blank, .left, .stay⟩,
  ⟨3, .one, .zero, .stay, .stay⟩,
  ⟨0, .zero, .zero, .stay, .left⟩,
  ⟨4, .blank, .zero, .right, .right⟩,
  ⟨2, .zero, .blank, .right, .right⟩,
  ⟨2, .zero, .blank, .right, .right⟩,
  ⟨4, .blank, .blank, .stay, .stay⟩,
  ⟨6, .blank, .one, .stay, .right⟩,
  ⟨4, .one, .zero, .stay, .stay⟩,
  ⟨6, .zero, .zero, .right, .stay⟩,
  ⟨1, .blank, .zero, .left, .left⟩,
  ⟨1, .blank, .zero, .left, .right⟩,
  ⟨5, .zero, .blank, .right, .left⟩,
  ⟨4, .blank, .one, .left, .stay⟩,
  ⟨2, .one, .one, .left, .stay⟩,
  ⟨5, .one, .blank, .left, .right⟩,
  ⟨4, .one, .zero, .right, .left⟩,
  ⟨0, .zero, .one, .right, .stay⟩,
  ⟨4, .blank, .one, .stay, .stay⟩,
  ⟨3, .blank, .zero, .right, .stay⟩,
  ⟨0, .blank, .one, .right, .left⟩,
  ⟨6, .blank, .blank, .stay, .left⟩,
  ⟨5, .blank, .zero, .left, .stay⟩,
  ⟨1, .blank, .blank, .left, .left⟩,
  ⟨3, .zero, .zero, .left, .right⟩,
  ⟨3, .blank, .blank, .left, .right⟩,
  ⟨3, .one, .blank, .stay, .left⟩,
  ⟨2, .zero, .zero, .left, .stay⟩,
  ⟨6, .one, .blank, .right, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
