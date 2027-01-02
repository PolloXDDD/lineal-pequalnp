import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨2, .one, .blank, .stay, .left⟩,
  ⟨4, .zero, .zero, .left, .stay⟩,
  ⟨3, .zero, .one, .stay, .right⟩,
  ⟨2, .one, .zero, .left, .right⟩,
  ⟨0, .one, .blank, .left, .left⟩,
  ⟨0, .zero, .one, .right, .stay⟩,
  ⟨5, .blank, .zero, .left, .right⟩,
  ⟨6, .one, .one, .stay, .stay⟩,
  ⟨3, .blank, .one, .stay, .stay⟩,
  ⟨3, .blank, .zero, .stay, .left⟩,
  ⟨2, .one, .blank, .stay, .stay⟩,
  ⟨4, .blank, .one, .left, .left⟩,
  ⟨6, .one, .one, .right, .left⟩,
  ⟨4, .blank, .one, .right, .stay⟩,
  ⟨0, .blank, .one, .right, .stay⟩,
  ⟨3, .zero, .blank, .right, .stay⟩,
  ⟨2, .one, .blank, .right, .right⟩,
  ⟨6, .zero, .zero, .right, .left⟩,
  ⟨4, .blank, .blank, .right, .right⟩,
  ⟨2, .one, .zero, .left, .right⟩,
  ⟨3, .blank, .blank, .right, .left⟩,
  ⟨0, .blank, .one, .left, .stay⟩,
  ⟨1, .one, .blank, .stay, .right⟩,
  ⟨4, .one, .zero, .left, .stay⟩,
  ⟨2, .one, .blank, .left, .left⟩,
  ⟨3, .blank, .blank, .stay, .right⟩,
  ⟨4, .zero, .one, .stay, .right⟩,
  ⟨4, .blank, .zero, .left, .right⟩,
  ⟨6, .blank, .one, .left, .stay⟩,
  ⟨4, .one, .blank, .right, .right⟩,
  ⟨0, .one, .blank, .left, .left⟩,
  ⟨4, .one, .zero, .stay, .right⟩,
  ⟨0, .blank, .blank, .left, .left⟩,
  ⟨6, .zero, .zero, .stay, .stay⟩,
  ⟨4, .zero, .zero, .left, .left⟩,
  ⟨5, .zero, .zero, .left, .stay⟩,
  ⟨2, .one, .blank, .stay, .stay⟩,
  ⟨0, .zero, .one, .stay, .stay⟩,
  ⟨1, .zero, .one, .stay, .left⟩,
  ⟨2, .blank, .blank, .right, .left⟩,
  ⟨0, .zero, .one, .left, .stay⟩,
  ⟨4, .one, .one, .right, .left⟩,
  ⟨0, .one, .zero, .left, .stay⟩,
  ⟨1, .blank, .one, .stay, .right⟩,
  ⟨4, .zero, .blank, .stay, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
