import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨5, .one, .blank, .left, .stay⟩,
  ⟨4, .zero, .one, .right, .stay⟩,
  ⟨2, .one, .blank, .right, .right⟩,
  ⟨6, .zero, .one, .left, .left⟩,
  ⟨2, .zero, .zero, .left, .right⟩,
  ⟨4, .blank, .blank, .right, .right⟩,
  ⟨4, .one, .one, .left, .right⟩,
  ⟨6, .zero, .blank, .right, .stay⟩,
  ⟨6, .blank, .zero, .left, .stay⟩,
  ⟨4, .one, .zero, .left, .stay⟩,
  ⟨1, .blank, .zero, .left, .left⟩,
  ⟨3, .zero, .zero, .right, .left⟩,
  ⟨2, .zero, .one, .left, .left⟩,
  ⟨5, .one, .zero, .stay, .right⟩,
  ⟨1, .blank, .zero, .right, .right⟩,
  ⟨2, .one, .zero, .right, .stay⟩,
  ⟨0, .zero, .zero, .stay, .left⟩,
  ⟨3, .blank, .blank, .right, .left⟩,
  ⟨4, .zero, .one, .right, .right⟩,
  ⟨3, .one, .one, .stay, .stay⟩,
  ⟨6, .zero, .zero, .left, .right⟩,
  ⟨1, .zero, .zero, .stay, .stay⟩,
  ⟨2, .one, .one, .right, .right⟩,
  ⟨0, .blank, .one, .right, .left⟩,
  ⟨4, .one, .zero, .right, .stay⟩,
  ⟨0, .zero, .one, .left, .stay⟩,
  ⟨6, .one, .blank, .right, .right⟩,
  ⟨1, .zero, .one, .left, .stay⟩,
  ⟨5, .one, .one, .stay, .stay⟩,
  ⟨2, .blank, .one, .left, .right⟩,
  ⟨2, .one, .blank, .left, .left⟩,
  ⟨1, .zero, .zero, .right, .right⟩,
  ⟨6, .one, .zero, .right, .right⟩,
  ⟨3, .one, .one, .left, .stay⟩,
  ⟨2, .zero, .one, .right, .left⟩,
  ⟨3, .zero, .zero, .stay, .left⟩,
  ⟨2, .one, .zero, .left, .right⟩,
  ⟨2, .one, .one, .stay, .left⟩,
  ⟨0, .zero, .blank, .right, .left⟩,
  ⟨2, .zero, .zero, .right, .left⟩,
  ⟨0, .zero, .blank, .left, .right⟩,
  ⟨4, .zero, .one, .left, .stay⟩,
  ⟨5, .one, .blank, .stay, .left⟩,
  ⟨0, .zero, .one, .stay, .stay⟩,
  ⟨6, .zero, .one, .right, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
