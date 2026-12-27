import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨6, .zero, .blank, .right, .left⟩,
  ⟨4, .one, .blank, .stay, .left⟩,
  ⟨4, .one, .blank, .right, .left⟩,
  ⟨3, .blank, .zero, .left, .right⟩,
  ⟨2, .one, .blank, .left, .stay⟩,
  ⟨5, .one, .one, .left, .left⟩,
  ⟨6, .zero, .one, .stay, .left⟩,
  ⟨5, .blank, .blank, .stay, .left⟩,
  ⟨4, .blank, .one, .right, .stay⟩,
  ⟨0, .one, .blank, .left, .left⟩,
  ⟨4, .blank, .zero, .left, .stay⟩,
  ⟨4, .one, .zero, .right, .left⟩,
  ⟨6, .blank, .zero, .stay, .right⟩,
  ⟨5, .blank, .one, .left, .left⟩,
  ⟨6, .blank, .zero, .left, .left⟩,
  ⟨5, .blank, .one, .right, .left⟩,
  ⟨0, .zero, .one, .left, .stay⟩,
  ⟨0, .zero, .blank, .right, .left⟩,
  ⟨6, .one, .blank, .right, .stay⟩,
  ⟨0, .one, .zero, .left, .right⟩,
  ⟨0, .zero, .zero, .stay, .left⟩,
  ⟨5, .zero, .blank, .left, .right⟩,
  ⟨5, .one, .zero, .left, .left⟩,
  ⟨2, .blank, .zero, .right, .right⟩,
  ⟨0, .blank, .blank, .left, .stay⟩,
  ⟨0, .blank, .one, .stay, .stay⟩,
  ⟨4, .blank, .zero, .stay, .right⟩,
  ⟨2, .one, .one, .right, .left⟩,
  ⟨1, .zero, .blank, .left, .stay⟩,
  ⟨4, .blank, .one, .stay, .left⟩,
  ⟨0, .one, .one, .left, .stay⟩,
  ⟨4, .one, .one, .stay, .right⟩,
  ⟨4, .zero, .zero, .left, .left⟩,
  ⟨6, .zero, .one, .right, .stay⟩,
  ⟨1, .blank, .one, .left, .stay⟩,
  ⟨4, .one, .blank, .stay, .stay⟩,
  ⟨5, .one, .one, .left, .right⟩,
  ⟨1, .blank, .zero, .stay, .left⟩,
  ⟨6, .zero, .one, .right, .stay⟩,
  ⟨4, .zero, .zero, .stay, .right⟩,
  ⟨3, .one, .one, .stay, .stay⟩,
  ⟨0, .one, .blank, .stay, .right⟩,
  ⟨3, .one, .one, .stay, .left⟩,
  ⟨3, .one, .zero, .left, .left⟩,
  ⟨2, .one, .one, .right, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
