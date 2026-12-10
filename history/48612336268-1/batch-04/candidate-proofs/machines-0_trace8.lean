import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨3, .blank, .one, .right, .right⟩,
  ⟨2, .blank, .one, .right, .left⟩,
  ⟨5, .zero, .blank, .left, .right⟩,
  ⟨4, .one, .blank, .stay, .left⟩,
  ⟨4, .zero, .blank, .stay, .right⟩,
  ⟨2, .blank, .one, .stay, .stay⟩,
  ⟨2, .one, .zero, .stay, .right⟩,
  ⟨0, .blank, .zero, .stay, .right⟩,
  ⟨6, .blank, .one, .right, .left⟩,
  ⟨6, .blank, .zero, .left, .left⟩,
  ⟨4, .zero, .blank, .stay, .right⟩,
  ⟨5, .zero, .blank, .left, .left⟩,
  ⟨0, .one, .one, .right, .stay⟩,
  ⟨0, .one, .zero, .right, .left⟩,
  ⟨6, .one, .blank, .stay, .stay⟩,
  ⟨4, .zero, .one, .left, .left⟩,
  ⟨3, .zero, .zero, .stay, .right⟩,
  ⟨6, .zero, .zero, .left, .left⟩,
  ⟨6, .zero, .blank, .right, .stay⟩,
  ⟨5, .zero, .zero, .right, .right⟩,
  ⟨2, .zero, .blank, .right, .right⟩,
  ⟨3, .zero, .zero, .left, .stay⟩,
  ⟨3, .zero, .one, .stay, .left⟩,
  ⟨4, .blank, .zero, .stay, .left⟩,
  ⟨6, .zero, .one, .stay, .left⟩,
  ⟨1, .zero, .blank, .right, .right⟩,
  ⟨4, .one, .one, .stay, .right⟩,
  ⟨3, .one, .zero, .left, .stay⟩,
  ⟨4, .zero, .zero, .stay, .left⟩,
  ⟨4, .zero, .blank, .right, .right⟩,
  ⟨2, .zero, .blank, .right, .left⟩,
  ⟨3, .one, .zero, .stay, .stay⟩,
  ⟨2, .blank, .one, .left, .stay⟩,
  ⟨4, .zero, .one, .stay, .right⟩,
  ⟨5, .zero, .zero, .stay, .right⟩,
  ⟨0, .zero, .zero, .stay, .left⟩,
  ⟨5, .blank, .zero, .left, .left⟩,
  ⟨4, .blank, .one, .right, .right⟩,
  ⟨5, .zero, .one, .left, .right⟩,
  ⟨6, .zero, .blank, .left, .right⟩,
  ⟨5, .zero, .zero, .left, .stay⟩,
  ⟨5, .one, .one, .stay, .right⟩,
  ⟨2, .one, .zero, .left, .right⟩,
  ⟨2, .one, .blank, .stay, .right⟩,
  ⟨2, .one, .zero, .stay, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
