import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨4, .zero, .zero, .right, .left⟩,
  ⟨1, .one, .zero, .right, .left⟩,
  ⟨2, .zero, .one, .right, .stay⟩,
  ⟨5, .zero, .blank, .left, .left⟩,
  ⟨4, .zero, .one, .stay, .stay⟩,
  ⟨2, .one, .blank, .left, .right⟩,
  ⟨0, .zero, .blank, .stay, .right⟩,
  ⟨4, .blank, .one, .right, .left⟩,
  ⟨2, .zero, .zero, .right, .right⟩,
  ⟨3, .one, .blank, .left, .left⟩,
  ⟨4, .zero, .one, .right, .left⟩,
  ⟨6, .zero, .blank, .stay, .left⟩,
  ⟨3, .one, .blank, .right, .left⟩,
  ⟨2, .one, .zero, .stay, .left⟩,
  ⟨1, .blank, .zero, .stay, .stay⟩,
  ⟨0, .blank, .one, .left, .left⟩,
  ⟨1, .zero, .blank, .right, .right⟩,
  ⟨2, .one, .zero, .right, .left⟩,
  ⟨1, .zero, .zero, .right, .right⟩,
  ⟨5, .zero, .one, .left, .stay⟩,
  ⟨6, .zero, .blank, .stay, .left⟩,
  ⟨0, .zero, .blank, .right, .left⟩,
  ⟨5, .zero, .one, .stay, .right⟩,
  ⟨0, .one, .blank, .left, .stay⟩,
  ⟨4, .zero, .blank, .left, .left⟩,
  ⟨2, .blank, .blank, .right, .stay⟩,
  ⟨0, .zero, .one, .right, .stay⟩,
  ⟨6, .zero, .blank, .left, .left⟩,
  ⟨5, .one, .one, .stay, .stay⟩,
  ⟨4, .blank, .one, .stay, .right⟩,
  ⟨5, .zero, .one, .right, .right⟩,
  ⟨4, .blank, .blank, .stay, .left⟩,
  ⟨4, .zero, .blank, .left, .stay⟩,
  ⟨4, .one, .one, .right, .right⟩,
  ⟨0, .blank, .one, .stay, .right⟩,
  ⟨3, .zero, .blank, .left, .left⟩,
  ⟨5, .zero, .zero, .right, .stay⟩,
  ⟨5, .zero, .one, .right, .stay⟩,
  ⟨0, .zero, .blank, .left, .stay⟩,
  ⟨0, .one, .zero, .stay, .left⟩,
  ⟨2, .zero, .zero, .left, .left⟩,
  ⟨1, .blank, .one, .right, .right⟩,
  ⟨5, .blank, .zero, .stay, .stay⟩,
  ⟨2, .one, .zero, .stay, .left⟩,
  ⟨0, .blank, .one, .right, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
