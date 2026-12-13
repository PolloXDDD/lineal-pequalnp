import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨2, .zero, .zero, .right, .left⟩,
  ⟨4, .one, .one, .right, .right⟩,
  ⟨6, .zero, .blank, .right, .stay⟩,
  ⟨3, .one, .blank, .stay, .right⟩,
  ⟨6, .blank, .blank, .left, .right⟩,
  ⟨5, .blank, .one, .stay, .stay⟩,
  ⟨0, .zero, .zero, .right, .left⟩,
  ⟨2, .blank, .one, .right, .right⟩,
  ⟨1, .one, .one, .right, .left⟩,
  ⟨2, .blank, .blank, .right, .left⟩,
  ⟨2, .zero, .one, .left, .stay⟩,
  ⟨4, .one, .one, .stay, .stay⟩,
  ⟨4, .blank, .blank, .left, .left⟩,
  ⟨1, .one, .zero, .left, .left⟩,
  ⟨0, .one, .one, .right, .left⟩,
  ⟨4, .one, .zero, .left, .right⟩,
  ⟨0, .one, .zero, .right, .right⟩,
  ⟨0, .one, .one, .right, .left⟩,
  ⟨2, .one, .one, .stay, .stay⟩,
  ⟨6, .blank, .blank, .stay, .stay⟩,
  ⟨1, .zero, .zero, .left, .stay⟩,
  ⟨1, .zero, .zero, .left, .stay⟩,
  ⟨2, .one, .blank, .stay, .right⟩,
  ⟨3, .blank, .zero, .left, .right⟩,
  ⟨4, .blank, .blank, .right, .left⟩,
  ⟨4, .blank, .zero, .right, .right⟩,
  ⟨4, .blank, .one, .left, .left⟩,
  ⟨0, .blank, .zero, .stay, .left⟩,
  ⟨2, .blank, .one, .right, .right⟩,
  ⟨5, .zero, .blank, .stay, .right⟩,
  ⟨3, .zero, .one, .right, .left⟩,
  ⟨3, .zero, .blank, .right, .left⟩,
  ⟨6, .blank, .blank, .stay, .right⟩,
  ⟨6, .blank, .zero, .left, .left⟩,
  ⟨6, .blank, .zero, .right, .left⟩,
  ⟨3, .one, .blank, .stay, .left⟩,
  ⟨5, .blank, .one, .right, .stay⟩,
  ⟨2, .blank, .blank, .right, .left⟩,
  ⟨2, .zero, .zero, .left, .stay⟩,
  ⟨1, .blank, .zero, .stay, .left⟩,
  ⟨1, .blank, .one, .left, .stay⟩,
  ⟨5, .one, .blank, .left, .stay⟩,
  ⟨1, .zero, .zero, .right, .stay⟩,
  ⟨4, .one, .zero, .right, .left⟩,
  ⟨3, .zero, .blank, .left, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
