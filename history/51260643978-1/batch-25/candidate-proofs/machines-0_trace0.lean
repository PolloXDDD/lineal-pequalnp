import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨0, .blank, .zero, .stay, .left⟩,
  ⟨2, .blank, .zero, .right, .right⟩,
  ⟨2, .blank, .one, .left, .stay⟩,
  ⟨3, .one, .one, .right, .right⟩,
  ⟨4, .blank, .blank, .stay, .stay⟩,
  ⟨5, .blank, .one, .right, .left⟩,
  ⟨5, .blank, .blank, .right, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨4, .zero, .blank, .left, .left⟩,
  ⟨0, .zero, .zero, .stay, .right⟩,
  ⟨3, .one, .blank, .left, .right⟩,
  ⟨6, .blank, .one, .right, .left⟩,
  ⟨0, .zero, .zero, .left, .stay⟩,
  ⟨4, .blank, .one, .right, .left⟩,
  ⟨6, .one, .one, .right, .right⟩,
  ⟨2, .blank, .zero, .right, .left⟩,
  ⟨5, .one, .one, .right, .stay⟩,
  ⟨6, .blank, .one, .left, .stay⟩,
  ⟨3, .zero, .zero, .left, .right⟩,
  ⟨1, .one, .one, .left, .right⟩,
  ⟨6, .zero, .one, .left, .left⟩,
  ⟨6, .blank, .blank, .stay, .right⟩,
  ⟨4, .one, .one, .left, .stay⟩,
  ⟨5, .zero, .zero, .stay, .left⟩,
  ⟨0, .one, .one, .right, .left⟩,
  ⟨4, .zero, .one, .left, .stay⟩,
  ⟨2, .one, .zero, .stay, .stay⟩,
  ⟨5, .zero, .zero, .stay, .left⟩,
  ⟨4, .blank, .one, .stay, .stay⟩,
  ⟨3, .one, .one, .left, .right⟩,
  ⟨2, .one, .blank, .stay, .right⟩,
  ⟨4, .blank, .zero, .left, .stay⟩,
  ⟨0, .one, .zero, .right, .stay⟩,
  ⟨2, .zero, .one, .left, .left⟩,
  ⟨4, .blank, .one, .right, .left⟩,
  ⟨4, .blank, .zero, .left, .right⟩,
  ⟨2, .zero, .one, .left, .stay⟩,
  ⟨4, .blank, .blank, .right, .left⟩,
  ⟨2, .one, .one, .right, .left⟩,
  ⟨6, .blank, .zero, .stay, .right⟩,
  ⟨2, .one, .zero, .right, .stay⟩,
  ⟨6, .blank, .one, .right, .stay⟩,
  ⟨3, .one, .blank, .stay, .left⟩,
  ⟨3, .zero, .one, .stay, .right⟩,
  ⟨1, .blank, .one, .left, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
