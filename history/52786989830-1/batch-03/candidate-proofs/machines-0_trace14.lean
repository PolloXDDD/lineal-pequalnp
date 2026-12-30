import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨2, .zero, .zero, .stay, .stay⟩,
  ⟨0, .one, .one, .left, .left⟩,
  ⟨4, .zero, .zero, .stay, .stay⟩,
  ⟨1, .zero, .zero, .right, .right⟩,
  ⟨6, .zero, .blank, .stay, .right⟩,
  ⟨4, .blank, .zero, .stay, .right⟩,
  ⟨4, .zero, .zero, .left, .right⟩,
  ⟨2, .one, .one, .right, .stay⟩,
  ⟨2, .one, .blank, .stay, .left⟩,
  ⟨0, .blank, .one, .stay, .left⟩,
  ⟨4, .blank, .blank, .stay, .stay⟩,
  ⟨0, .one, .zero, .stay, .left⟩,
  ⟨5, .one, .blank, .right, .stay⟩,
  ⟨5, .one, .zero, .stay, .stay⟩,
  ⟨0, .one, .blank, .right, .stay⟩,
  ⟨3, .blank, .one, .stay, .stay⟩,
  ⟨3, .blank, .one, .right, .stay⟩,
  ⟨4, .one, .one, .left, .stay⟩,
  ⟨3, .one, .zero, .right, .stay⟩,
  ⟨2, .zero, .blank, .right, .right⟩,
  ⟨2, .blank, .one, .right, .left⟩,
  ⟨3, .blank, .blank, .left, .right⟩,
  ⟨0, .blank, .blank, .stay, .left⟩,
  ⟨0, .zero, .zero, .stay, .stay⟩,
  ⟨6, .zero, .zero, .stay, .stay⟩,
  ⟨5, .blank, .blank, .left, .stay⟩,
  ⟨0, .one, .one, .left, .right⟩,
  ⟨3, .one, .one, .left, .left⟩,
  ⟨4, .one, .blank, .left, .right⟩,
  ⟨0, .blank, .zero, .stay, .left⟩,
  ⟨4, .zero, .blank, .left, .left⟩,
  ⟨3, .blank, .blank, .stay, .right⟩,
  ⟨5, .blank, .zero, .stay, .stay⟩,
  ⟨0, .one, .blank, .right, .right⟩,
  ⟨2, .blank, .zero, .stay, .stay⟩,
  ⟨5, .one, .one, .right, .stay⟩,
  ⟨1, .one, .zero, .right, .stay⟩,
  ⟨5, .zero, .blank, .stay, .left⟩,
  ⟨6, .blank, .zero, .right, .stay⟩,
  ⟨6, .one, .blank, .right, .stay⟩,
  ⟨2, .blank, .one, .stay, .stay⟩,
  ⟨0, .zero, .blank, .right, .stay⟩,
  ⟨4, .one, .zero, .right, .stay⟩,
  ⟨5, .blank, .one, .right, .left⟩,
  ⟨4, .blank, .one, .left, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
