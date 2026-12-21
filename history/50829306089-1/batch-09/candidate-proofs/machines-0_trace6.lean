import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨1, .zero, .zero, .left, .right⟩,
  ⟨6, .blank, .blank, .left, .left⟩,
  ⟨6, .blank, .one, .stay, .right⟩,
  ⟨1, .blank, .one, .stay, .left⟩,
  ⟨0, .blank, .blank, .stay, .stay⟩,
  ⟨6, .zero, .zero, .left, .right⟩,
  ⟨1, .blank, .blank, .stay, .right⟩,
  ⟨2, .blank, .blank, .right, .right⟩,
  ⟨2, .blank, .zero, .left, .left⟩,
  ⟨2, .blank, .one, .left, .stay⟩,
  ⟨3, .zero, .blank, .stay, .stay⟩,
  ⟨2, .one, .one, .left, .stay⟩,
  ⟨1, .zero, .blank, .left, .stay⟩,
  ⟨1, .zero, .zero, .stay, .left⟩,
  ⟨1, .blank, .one, .stay, .right⟩,
  ⟨5, .zero, .zero, .right, .right⟩,
  ⟨4, .one, .zero, .right, .left⟩,
  ⟨2, .blank, .zero, .right, .stay⟩,
  ⟨0, .blank, .blank, .stay, .left⟩,
  ⟨2, .zero, .blank, .right, .left⟩,
  ⟨6, .one, .one, .left, .stay⟩,
  ⟨2, .one, .blank, .stay, .left⟩,
  ⟨4, .zero, .one, .left, .stay⟩,
  ⟨1, .one, .zero, .left, .left⟩,
  ⟨0, .one, .zero, .stay, .left⟩,
  ⟨6, .blank, .zero, .right, .right⟩,
  ⟨1, .one, .blank, .right, .stay⟩,
  ⟨2, .one, .blank, .left, .right⟩,
  ⟨2, .blank, .blank, .stay, .right⟩,
  ⟨2, .blank, .zero, .stay, .right⟩,
  ⟨4, .blank, .one, .left, .stay⟩,
  ⟨5, .zero, .zero, .left, .right⟩,
  ⟨2, .one, .zero, .stay, .left⟩,
  ⟨6, .blank, .zero, .left, .right⟩,
  ⟨1, .blank, .blank, .stay, .left⟩,
  ⟨0, .blank, .one, .left, .right⟩,
  ⟨4, .blank, .zero, .stay, .stay⟩,
  ⟨4, .blank, .one, .left, .left⟩,
  ⟨4, .blank, .blank, .left, .right⟩,
  ⟨4, .one, .zero, .right, .right⟩,
  ⟨5, .zero, .blank, .right, .right⟩,
  ⟨0, .blank, .zero, .right, .stay⟩,
  ⟨4, .zero, .blank, .right, .stay⟩,
  ⟨5, .blank, .one, .left, .left⟩,
  ⟨4, .one, .zero, .left, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
