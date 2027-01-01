import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨5, .zero, .zero, .stay, .stay⟩,
  ⟨5, .blank, .zero, .left, .right⟩,
  ⟨6, .zero, .blank, .left, .stay⟩,
  ⟨0, .zero, .zero, .right, .left⟩,
  ⟨1, .zero, .zero, .left, .right⟩,
  ⟨5, .blank, .blank, .right, .left⟩,
  ⟨4, .one, .blank, .right, .right⟩,
  ⟨6, .blank, .zero, .left, .stay⟩,
  ⟨2, .blank, .one, .right, .left⟩,
  ⟨3, .one, .blank, .left, .left⟩,
  ⟨1, .zero, .blank, .right, .right⟩,
  ⟨5, .zero, .one, .left, .left⟩,
  ⟨2, .one, .blank, .right, .right⟩,
  ⟨0, .one, .zero, .stay, .stay⟩,
  ⟨2, .zero, .zero, .stay, .left⟩,
  ⟨2, .blank, .zero, .left, .left⟩,
  ⟨3, .zero, .blank, .left, .left⟩,
  ⟨5, .zero, .blank, .right, .right⟩,
  ⟨0, .one, .zero, .left, .stay⟩,
  ⟨3, .one, .zero, .stay, .right⟩,
  ⟨5, .zero, .zero, .right, .stay⟩,
  ⟨0, .blank, .one, .left, .stay⟩,
  ⟨0, .zero, .zero, .right, .left⟩,
  ⟨1, .zero, .blank, .left, .left⟩,
  ⟨6, .blank, .zero, .right, .left⟩,
  ⟨5, .one, .blank, .left, .left⟩,
  ⟨4, .one, .blank, .right, .right⟩,
  ⟨2, .blank, .one, .stay, .left⟩,
  ⟨4, .zero, .one, .stay, .left⟩,
  ⟨4, .one, .zero, .left, .stay⟩,
  ⟨2, .zero, .blank, .left, .left⟩,
  ⟨3, .zero, .one, .right, .left⟩,
  ⟨4, .one, .one, .right, .stay⟩,
  ⟨4, .zero, .one, .stay, .right⟩,
  ⟨4, .blank, .zero, .stay, .right⟩,
  ⟨0, .zero, .blank, .stay, .stay⟩,
  ⟨6, .zero, .one, .stay, .stay⟩,
  ⟨4, .one, .zero, .stay, .stay⟩,
  ⟨6, .zero, .one, .left, .stay⟩,
  ⟨0, .zero, .one, .right, .stay⟩,
  ⟨5, .zero, .zero, .left, .stay⟩,
  ⟨3, .blank, .zero, .left, .right⟩,
  ⟨5, .blank, .one, .stay, .stay⟩,
  ⟨0, .one, .blank, .left, .stay⟩,
  ⟨5, .zero, .blank, .right, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
