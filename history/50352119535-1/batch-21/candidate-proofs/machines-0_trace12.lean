import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨4, .blank, .blank, .stay, .stay⟩,
  ⟨3, .blank, .zero, .stay, .right⟩,
  ⟨4, .one, .one, .left, .right⟩,
  ⟨6, .zero, .one, .left, .left⟩,
  ⟨4, .one, .one, .left, .left⟩,
  ⟨0, .zero, .zero, .stay, .stay⟩,
  ⟨4, .one, .blank, .stay, .stay⟩,
  ⟨6, .one, .blank, .left, .stay⟩,
  ⟨3, .zero, .zero, .right, .stay⟩,
  ⟨6, .one, .blank, .stay, .left⟩,
  ⟨0, .zero, .blank, .right, .left⟩,
  ⟨1, .blank, .one, .left, .right⟩,
  ⟨6, .zero, .one, .right, .left⟩,
  ⟨4, .blank, .one, .right, .left⟩,
  ⟨4, .blank, .blank, .right, .right⟩,
  ⟨4, .one, .blank, .right, .right⟩,
  ⟨3, .blank, .zero, .stay, .right⟩,
  ⟨5, .one, .one, .left, .right⟩,
  ⟨4, .blank, .blank, .right, .stay⟩,
  ⟨0, .zero, .one, .stay, .right⟩,
  ⟨0, .blank, .zero, .stay, .stay⟩,
  ⟨5, .blank, .blank, .left, .right⟩,
  ⟨2, .zero, .zero, .right, .left⟩,
  ⟨3, .zero, .zero, .left, .left⟩,
  ⟨4, .zero, .blank, .right, .stay⟩,
  ⟨2, .blank, .zero, .left, .left⟩,
  ⟨2, .zero, .zero, .right, .stay⟩,
  ⟨0, .one, .one, .right, .right⟩,
  ⟨2, .blank, .blank, .right, .right⟩,
  ⟨3, .blank, .one, .left, .stay⟩,
  ⟨3, .one, .one, .right, .left⟩,
  ⟨1, .one, .blank, .stay, .right⟩,
  ⟨4, .one, .one, .right, .stay⟩,
  ⟨1, .one, .zero, .right, .stay⟩,
  ⟨3, .blank, .zero, .stay, .stay⟩,
  ⟨6, .zero, .blank, .left, .right⟩,
  ⟨1, .zero, .one, .left, .stay⟩,
  ⟨6, .blank, .zero, .stay, .left⟩,
  ⟨4, .one, .zero, .stay, .right⟩,
  ⟨2, .zero, .one, .stay, .left⟩,
  ⟨1, .zero, .one, .stay, .right⟩,
  ⟨6, .zero, .blank, .stay, .stay⟩,
  ⟨4, .blank, .zero, .left, .left⟩,
  ⟨6, .zero, .zero, .left, .stay⟩,
  ⟨4, .blank, .one, .stay, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
