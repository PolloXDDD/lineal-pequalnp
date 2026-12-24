import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨2, .one, .blank, .left, .stay⟩,
  ⟨4, .blank, .blank, .right, .stay⟩,
  ⟨5, .one, .one, .left, .right⟩,
  ⟨0, .zero, .zero, .left, .right⟩,
  ⟨0, .zero, .blank, .left, .right⟩,
  ⟨0, .one, .zero, .stay, .left⟩,
  ⟨2, .zero, .blank, .right, .right⟩,
  ⟨2, .blank, .one, .stay, .right⟩,
  ⟨1, .one, .zero, .left, .right⟩,
  ⟨2, .one, .blank, .left, .stay⟩,
  ⟨4, .one, .one, .left, .stay⟩,
  ⟨4, .one, .one, .left, .stay⟩,
  ⟨0, .zero, .blank, .right, .right⟩,
  ⟨6, .blank, .one, .left, .stay⟩,
  ⟨1, .blank, .zero, .right, .stay⟩,
  ⟨4, .one, .blank, .right, .stay⟩,
  ⟨2, .blank, .blank, .right, .right⟩,
  ⟨4, .blank, .blank, .right, .stay⟩,
  ⟨5, .blank, .zero, .left, .stay⟩,
  ⟨3, .one, .blank, .right, .right⟩,
  ⟨4, .blank, .blank, .stay, .stay⟩,
  ⟨2, .zero, .one, .right, .right⟩,
  ⟨4, .blank, .blank, .right, .right⟩,
  ⟨6, .one, .zero, .left, .left⟩,
  ⟨4, .blank, .zero, .left, .left⟩,
  ⟨6, .one, .zero, .left, .left⟩,
  ⟨4, .zero, .one, .right, .stay⟩,
  ⟨2, .blank, .one, .right, .stay⟩,
  ⟨1, .blank, .blank, .stay, .stay⟩,
  ⟨6, .zero, .one, .right, .left⟩,
  ⟨6, .blank, .zero, .left, .right⟩,
  ⟨4, .zero, .blank, .right, .left⟩,
  ⟨1, .blank, .one, .left, .stay⟩,
  ⟨1, .zero, .blank, .left, .left⟩,
  ⟨6, .blank, .zero, .right, .stay⟩,
  ⟨1, .zero, .blank, .left, .right⟩,
  ⟨5, .one, .zero, .left, .stay⟩,
  ⟨3, .zero, .zero, .right, .left⟩,
  ⟨0, .blank, .blank, .right, .left⟩,
  ⟨5, .blank, .zero, .right, .left⟩,
  ⟨3, .one, .one, .right, .stay⟩,
  ⟨4, .one, .zero, .right, .right⟩,
  ⟨6, .one, .blank, .right, .stay⟩,
  ⟨4, .zero, .blank, .right, .left⟩,
  ⟨4, .blank, .one, .left, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
