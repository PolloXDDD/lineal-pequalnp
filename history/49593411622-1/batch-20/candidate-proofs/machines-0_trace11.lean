import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨3, .blank, .zero, .stay, .stay⟩,
  ⟨4, .blank, .zero, .left, .stay⟩,
  ⟨2, .blank, .zero, .right, .right⟩,
  ⟨4, .one, .blank, .stay, .stay⟩,
  ⟨6, .one, .blank, .stay, .stay⟩,
  ⟨4, .one, .one, .left, .left⟩,
  ⟨4, .blank, .one, .right, .left⟩,
  ⟨2, .blank, .blank, .stay, .stay⟩,
  ⟨4, .zero, .zero, .stay, .left⟩,
  ⟨1, .zero, .one, .right, .stay⟩,
  ⟨3, .blank, .one, .stay, .stay⟩,
  ⟨1, .one, .blank, .left, .left⟩,
  ⟨4, .zero, .zero, .stay, .right⟩,
  ⟨2, .zero, .zero, .right, .right⟩,
  ⟨6, .one, .blank, .left, .left⟩,
  ⟨3, .zero, .one, .left, .stay⟩,
  ⟨6, .zero, .one, .left, .right⟩,
  ⟨4, .one, .blank, .right, .stay⟩,
  ⟨5, .one, .one, .left, .right⟩,
  ⟨0, .zero, .zero, .right, .stay⟩,
  ⟨0, .one, .one, .right, .stay⟩,
  ⟨5, .one, .one, .left, .right⟩,
  ⟨0, .one, .one, .left, .left⟩,
  ⟨4, .one, .zero, .right, .stay⟩,
  ⟨4, .zero, .blank, .right, .stay⟩,
  ⟨1, .blank, .zero, .left, .left⟩,
  ⟨3, .one, .blank, .left, .stay⟩,
  ⟨4, .one, .blank, .stay, .right⟩,
  ⟨5, .blank, .one, .right, .left⟩,
  ⟨1, .zero, .zero, .left, .stay⟩,
  ⟨4, .zero, .one, .right, .right⟩,
  ⟨5, .one, .zero, .left, .left⟩,
  ⟨3, .zero, .blank, .stay, .right⟩,
  ⟨6, .blank, .zero, .stay, .right⟩,
  ⟨5, .one, .one, .right, .left⟩,
  ⟨2, .zero, .zero, .left, .left⟩,
  ⟨2, .one, .one, .left, .left⟩,
  ⟨0, .one, .blank, .right, .left⟩,
  ⟨4, .zero, .zero, .stay, .left⟩,
  ⟨2, .one, .zero, .right, .right⟩,
  ⟨2, .one, .zero, .stay, .right⟩,
  ⟨5, .blank, .one, .left, .right⟩,
  ⟨6, .one, .one, .right, .left⟩,
  ⟨3, .blank, .zero, .left, .right⟩,
  ⟨1, .zero, .one, .stay, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
