import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨4, .blank, .one, .left, .right⟩,
  ⟨6, .zero, .zero, .left, .right⟩,
  ⟨0, .zero, .zero, .left, .right⟩,
  ⟨1, .blank, .one, .left, .left⟩,
  ⟨3, .one, .blank, .stay, .right⟩,
  ⟨4, .zero, .blank, .left, .left⟩,
  ⟨4, .blank, .one, .left, .right⟩,
  ⟨1, .zero, .blank, .stay, .stay⟩,
  ⟨6, .blank, .one, .left, .stay⟩,
  ⟨4, .zero, .one, .left, .left⟩,
  ⟨1, .one, .zero, .left, .left⟩,
  ⟨4, .one, .zero, .stay, .left⟩,
  ⟨6, .zero, .blank, .stay, .stay⟩,
  ⟨5, .zero, .one, .right, .right⟩,
  ⟨5, .zero, .one, .right, .left⟩,
  ⟨5, .one, .blank, .right, .right⟩,
  ⟨3, .one, .zero, .stay, .left⟩,
  ⟨4, .blank, .one, .stay, .right⟩,
  ⟨1, .one, .zero, .left, .stay⟩,
  ⟨4, .blank, .blank, .stay, .left⟩,
  ⟨1, .blank, .blank, .stay, .right⟩,
  ⟨4, .one, .blank, .right, .left⟩,
  ⟨5, .zero, .one, .stay, .right⟩,
  ⟨6, .blank, .blank, .right, .stay⟩,
  ⟨6, .blank, .one, .stay, .left⟩,
  ⟨4, .one, .blank, .right, .left⟩,
  ⟨0, .blank, .one, .right, .stay⟩,
  ⟨0, .zero, .zero, .left, .stay⟩,
  ⟨4, .one, .zero, .left, .stay⟩,
  ⟨3, .one, .one, .stay, .stay⟩,
  ⟨3, .one, .blank, .stay, .stay⟩,
  ⟨6, .one, .zero, .stay, .left⟩,
  ⟨3, .one, .blank, .right, .left⟩,
  ⟨1, .blank, .zero, .left, .stay⟩,
  ⟨0, .blank, .blank, .stay, .right⟩,
  ⟨2, .one, .zero, .stay, .right⟩,
  ⟨2, .blank, .one, .left, .stay⟩,
  ⟨3, .zero, .zero, .right, .right⟩,
  ⟨5, .one, .one, .stay, .left⟩,
  ⟨2, .one, .zero, .stay, .left⟩,
  ⟨2, .one, .one, .stay, .stay⟩,
  ⟨2, .blank, .zero, .stay, .right⟩,
  ⟨6, .zero, .zero, .right, .left⟩,
  ⟨5, .blank, .one, .stay, .left⟩,
  ⟨2, .zero, .blank, .left, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
