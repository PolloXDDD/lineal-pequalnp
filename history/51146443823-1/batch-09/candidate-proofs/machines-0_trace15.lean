import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨6, .zero, .blank, .left, .stay⟩,
  ⟨2, .one, .blank, .left, .right⟩,
  ⟨2, .blank, .one, .right, .right⟩,
  ⟨1, .one, .blank, .stay, .left⟩,
  ⟨3, .one, .one, .stay, .stay⟩,
  ⟨0, .one, .zero, .right, .right⟩,
  ⟨3, .one, .one, .left, .stay⟩,
  ⟨2, .one, .one, .stay, .stay⟩,
  ⟨0, .one, .one, .right, .right⟩,
  ⟨4, .blank, .one, .right, .right⟩,
  ⟨4, .zero, .blank, .left, .left⟩,
  ⟨5, .one, .one, .stay, .right⟩,
  ⟨4, .blank, .zero, .stay, .right⟩,
  ⟨5, .one, .zero, .stay, .right⟩,
  ⟨6, .one, .zero, .stay, .stay⟩,
  ⟨5, .blank, .blank, .left, .stay⟩,
  ⟨5, .blank, .zero, .stay, .left⟩,
  ⟨2, .blank, .one, .left, .left⟩,
  ⟨4, .blank, .blank, .stay, .stay⟩,
  ⟨4, .zero, .zero, .left, .stay⟩,
  ⟨6, .one, .one, .right, .right⟩,
  ⟨4, .zero, .zero, .stay, .stay⟩,
  ⟨2, .blank, .one, .right, .left⟩,
  ⟨0, .blank, .zero, .left, .stay⟩,
  ⟨4, .one, .blank, .left, .left⟩,
  ⟨3, .one, .zero, .right, .stay⟩,
  ⟨2, .zero, .zero, .stay, .right⟩,
  ⟨2, .zero, .zero, .right, .right⟩,
  ⟨0, .zero, .one, .stay, .stay⟩,
  ⟨3, .blank, .zero, .left, .stay⟩,
  ⟨1, .one, .zero, .stay, .left⟩,
  ⟨0, .one, .one, .stay, .right⟩,
  ⟨6, .one, .blank, .left, .left⟩,
  ⟨5, .one, .one, .right, .left⟩,
  ⟨3, .zero, .zero, .left, .stay⟩,
  ⟨3, .one, .zero, .left, .right⟩,
  ⟨6, .zero, .blank, .right, .stay⟩,
  ⟨4, .zero, .zero, .right, .stay⟩,
  ⟨0, .blank, .zero, .left, .right⟩,
  ⟨2, .one, .zero, .stay, .stay⟩,
  ⟨4, .zero, .zero, .left, .stay⟩,
  ⟨4, .zero, .zero, .right, .left⟩,
  ⟨4, .one, .blank, .right, .stay⟩,
  ⟨0, .blank, .blank, .stay, .stay⟩,
  ⟨5, .blank, .zero, .right, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
