import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨2, .zero, .zero, .stay, .left⟩,
  ⟨2, .blank, .zero, .right, .stay⟩,
  ⟨6, .zero, .one, .right, .left⟩,
  ⟨2, .zero, .zero, .left, .stay⟩,
  ⟨4, .one, .one, .left, .right⟩,
  ⟨0, .blank, .one, .left, .right⟩,
  ⟨1, .blank, .zero, .left, .stay⟩,
  ⟨5, .one, .zero, .right, .left⟩,
  ⟨1, .zero, .one, .left, .right⟩,
  ⟨0, .blank, .blank, .right, .left⟩,
  ⟨2, .zero, .one, .stay, .stay⟩,
  ⟨5, .blank, .zero, .left, .stay⟩,
  ⟨5, .zero, .blank, .left, .right⟩,
  ⟨0, .blank, .blank, .left, .stay⟩,
  ⟨4, .one, .one, .stay, .right⟩,
  ⟨5, .blank, .one, .stay, .stay⟩,
  ⟨4, .one, .zero, .right, .stay⟩,
  ⟨2, .one, .zero, .right, .stay⟩,
  ⟨2, .one, .blank, .stay, .stay⟩,
  ⟨4, .blank, .blank, .right, .stay⟩,
  ⟨1, .one, .one, .stay, .left⟩,
  ⟨2, .zero, .blank, .right, .left⟩,
  ⟨6, .zero, .blank, .stay, .right⟩,
  ⟨2, .one, .one, .left, .right⟩,
  ⟨1, .zero, .zero, .right, .left⟩,
  ⟨3, .zero, .one, .stay, .left⟩,
  ⟨4, .blank, .zero, .right, .stay⟩,
  ⟨3, .zero, .zero, .left, .right⟩,
  ⟨4, .zero, .zero, .stay, .left⟩,
  ⟨4, .zero, .blank, .left, .stay⟩,
  ⟨2, .one, .blank, .left, .left⟩,
  ⟨1, .zero, .blank, .left, .left⟩,
  ⟨0, .zero, .one, .stay, .right⟩,
  ⟨3, .one, .blank, .right, .right⟩,
  ⟨2, .one, .zero, .left, .left⟩,
  ⟨6, .zero, .zero, .left, .stay⟩,
  ⟨5, .blank, .zero, .right, .right⟩,
  ⟨1, .one, .one, .left, .left⟩,
  ⟨5, .zero, .zero, .right, .left⟩,
  ⟨1, .one, .blank, .right, .left⟩,
  ⟨4, .blank, .blank, .right, .stay⟩,
  ⟨5, .one, .blank, .stay, .left⟩,
  ⟨1, .blank, .zero, .stay, .stay⟩,
  ⟨5, .one, .blank, .stay, .left⟩,
  ⟨3, .zero, .zero, .stay, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
