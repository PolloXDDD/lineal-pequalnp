import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨4, .zero, .zero, .left, .stay⟩,
  ⟨1, .blank, .one, .stay, .stay⟩,
  ⟨0, .blank, .zero, .right, .right⟩,
  ⟨1, .zero, .blank, .right, .left⟩,
  ⟨0, .blank, .zero, .left, .right⟩,
  ⟨6, .zero, .one, .left, .right⟩,
  ⟨3, .zero, .blank, .right, .stay⟩,
  ⟨6, .blank, .one, .stay, .left⟩,
  ⟨2, .blank, .blank, .left, .stay⟩,
  ⟨4, .blank, .zero, .right, .left⟩,
  ⟨2, .zero, .blank, .left, .left⟩,
  ⟨4, .zero, .zero, .right, .left⟩,
  ⟨1, .zero, .one, .left, .stay⟩,
  ⟨2, .blank, .zero, .left, .right⟩,
  ⟨2, .one, .blank, .left, .left⟩,
  ⟨3, .blank, .one, .stay, .left⟩,
  ⟨3, .zero, .zero, .left, .left⟩,
  ⟨4, .one, .zero, .stay, .stay⟩,
  ⟨6, .zero, .one, .left, .right⟩,
  ⟨6, .one, .one, .left, .left⟩,
  ⟨6, .blank, .blank, .stay, .left⟩,
  ⟨5, .zero, .blank, .right, .stay⟩,
  ⟨1, .blank, .one, .left, .left⟩,
  ⟨4, .blank, .zero, .right, .right⟩,
  ⟨2, .zero, .one, .stay, .left⟩,
  ⟨0, .blank, .zero, .left, .stay⟩,
  ⟨0, .one, .blank, .left, .left⟩,
  ⟨1, .zero, .one, .right, .right⟩,
  ⟨1, .blank, .blank, .stay, .right⟩,
  ⟨6, .zero, .one, .right, .right⟩,
  ⟨5, .one, .one, .left, .stay⟩,
  ⟨2, .blank, .one, .left, .stay⟩,
  ⟨4, .zero, .blank, .left, .stay⟩,
  ⟨6, .blank, .zero, .right, .stay⟩,
  ⟨5, .blank, .blank, .left, .left⟩,
  ⟨6, .blank, .zero, .left, .stay⟩,
  ⟨0, .zero, .one, .stay, .stay⟩,
  ⟨4, .blank, .one, .right, .stay⟩,
  ⟨0, .one, .zero, .left, .left⟩,
  ⟨5, .blank, .zero, .stay, .left⟩,
  ⟨3, .one, .blank, .right, .right⟩,
  ⟨0, .zero, .zero, .stay, .right⟩,
  ⟨6, .zero, .zero, .right, .right⟩,
  ⟨4, .blank, .one, .left, .left⟩,
  ⟨4, .blank, .zero, .stay, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
