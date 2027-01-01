import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨3, .blank, .one, .right, .stay⟩,
  ⟨2, .zero, .blank, .stay, .left⟩,
  ⟨0, .blank, .blank, .stay, .left⟩,
  ⟨0, .blank, .blank, .right, .stay⟩,
  ⟨2, .one, .blank, .right, .right⟩,
  ⟨6, .zero, .blank, .right, .right⟩,
  ⟨1, .blank, .blank, .stay, .left⟩,
  ⟨2, .blank, .blank, .right, .left⟩,
  ⟨3, .zero, .one, .left, .left⟩,
  ⟨4, .zero, .one, .right, .left⟩,
  ⟨6, .blank, .zero, .stay, .stay⟩,
  ⟨6, .blank, .blank, .right, .stay⟩,
  ⟨4, .zero, .one, .right, .left⟩,
  ⟨6, .blank, .blank, .right, .left⟩,
  ⟨0, .one, .zero, .stay, .stay⟩,
  ⟨6, .blank, .blank, .stay, .left⟩,
  ⟨0, .blank, .blank, .right, .stay⟩,
  ⟨5, .zero, .blank, .stay, .left⟩,
  ⟨1, .one, .one, .left, .stay⟩,
  ⟨2, .one, .zero, .left, .left⟩,
  ⟨5, .zero, .zero, .left, .stay⟩,
  ⟨0, .one, .blank, .right, .left⟩,
  ⟨2, .blank, .blank, .left, .stay⟩,
  ⟨3, .one, .blank, .right, .right⟩,
  ⟨3, .blank, .blank, .left, .left⟩,
  ⟨4, .zero, .blank, .right, .left⟩,
  ⟨0, .blank, .one, .left, .stay⟩,
  ⟨6, .one, .one, .stay, .right⟩,
  ⟨4, .blank, .zero, .stay, .left⟩,
  ⟨0, .one, .one, .stay, .left⟩,
  ⟨2, .zero, .blank, .left, .stay⟩,
  ⟨5, .one, .one, .stay, .right⟩,
  ⟨4, .zero, .zero, .left, .left⟩,
  ⟨4, .blank, .blank, .left, .right⟩,
  ⟨5, .blank, .zero, .left, .stay⟩,
  ⟨2, .blank, .one, .stay, .stay⟩,
  ⟨2, .zero, .one, .left, .right⟩,
  ⟨6, .zero, .blank, .right, .stay⟩,
  ⟨1, .one, .blank, .left, .right⟩,
  ⟨0, .zero, .zero, .stay, .stay⟩,
  ⟨0, .one, .one, .right, .right⟩,
  ⟨5, .blank, .one, .stay, .stay⟩,
  ⟨4, .one, .zero, .left, .right⟩,
  ⟨2, .blank, .blank, .left, .left⟩,
  ⟨0, .zero, .blank, .right, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
