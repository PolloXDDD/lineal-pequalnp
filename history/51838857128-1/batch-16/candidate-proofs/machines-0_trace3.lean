import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨4, .zero, .blank, .stay, .stay⟩,
  ⟨1, .blank, .zero, .stay, .right⟩,
  ⟨4, .zero, .one, .right, .left⟩,
  ⟨6, .zero, .one, .left, .stay⟩,
  ⟨2, .blank, .one, .right, .right⟩,
  ⟨2, .blank, .zero, .left, .stay⟩,
  ⟨2, .blank, .blank, .stay, .left⟩,
  ⟨2, .blank, .blank, .stay, .right⟩,
  ⟨3, .blank, .zero, .right, .stay⟩,
  ⟨4, .zero, .blank, .stay, .left⟩,
  ⟨0, .zero, .zero, .left, .right⟩,
  ⟨3, .one, .one, .right, .left⟩,
  ⟨0, .zero, .blank, .left, .stay⟩,
  ⟨2, .zero, .blank, .left, .left⟩,
  ⟨1, .one, .one, .stay, .left⟩,
  ⟨4, .one, .blank, .stay, .left⟩,
  ⟨0, .one, .one, .stay, .stay⟩,
  ⟨0, .blank, .zero, .left, .stay⟩,
  ⟨3, .one, .blank, .stay, .right⟩,
  ⟨6, .zero, .one, .right, .left⟩,
  ⟨6, .one, .one, .right, .left⟩,
  ⟨6, .one, .zero, .right, .stay⟩,
  ⟨0, .zero, .zero, .left, .right⟩,
  ⟨2, .one, .one, .left, .stay⟩,
  ⟨3, .one, .blank, .left, .right⟩,
  ⟨3, .zero, .zero, .left, .right⟩,
  ⟨0, .blank, .blank, .left, .right⟩,
  ⟨1, .one, .blank, .right, .stay⟩,
  ⟨1, .zero, .blank, .left, .stay⟩,
  ⟨0, .one, .blank, .stay, .left⟩,
  ⟨4, .blank, .blank, .right, .left⟩,
  ⟨2, .one, .blank, .right, .right⟩,
  ⟨2, .one, .one, .stay, .left⟩,
  ⟨4, .blank, .zero, .right, .right⟩,
  ⟨4, .blank, .zero, .stay, .stay⟩,
  ⟨4, .zero, .blank, .stay, .left⟩,
  ⟨4, .blank, .one, .right, .stay⟩,
  ⟨4, .one, .zero, .right, .left⟩,
  ⟨0, .zero, .blank, .right, .right⟩,
  ⟨1, .one, .one, .left, .left⟩,
  ⟨5, .one, .one, .stay, .left⟩,
  ⟨1, .zero, .one, .left, .right⟩,
  ⟨2, .blank, .zero, .stay, .right⟩,
  ⟨5, .blank, .blank, .left, .stay⟩,
  ⟨5, .blank, .zero, .left, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
