import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨6, .zero, .blank, .left, .left⟩,
  ⟨2, .one, .zero, .left, .right⟩,
  ⟨0, .one, .one, .left, .stay⟩,
  ⟨4, .blank, .one, .left, .left⟩,
  ⟨4, .zero, .blank, .stay, .right⟩,
  ⟨4, .one, .one, .right, .stay⟩,
  ⟨4, .blank, .zero, .stay, .left⟩,
  ⟨0, .blank, .blank, .stay, .stay⟩,
  ⟨2, .zero, .one, .right, .left⟩,
  ⟨2, .blank, .zero, .right, .left⟩,
  ⟨1, .blank, .zero, .stay, .right⟩,
  ⟨1, .zero, .zero, .right, .stay⟩,
  ⟨6, .blank, .one, .stay, .stay⟩,
  ⟨1, .zero, .zero, .right, .right⟩,
  ⟨0, .one, .zero, .left, .left⟩,
  ⟨4, .one, .zero, .right, .right⟩,
  ⟨2, .one, .blank, .right, .stay⟩,
  ⟨5, .blank, .zero, .stay, .right⟩,
  ⟨0, .blank, .one, .right, .right⟩,
  ⟨6, .one, .one, .stay, .right⟩,
  ⟨2, .blank, .zero, .right, .right⟩,
  ⟨6, .blank, .blank, .left, .left⟩,
  ⟨2, .blank, .zero, .left, .stay⟩,
  ⟨6, .zero, .one, .right, .stay⟩,
  ⟨4, .zero, .zero, .right, .right⟩,
  ⟨0, .blank, .zero, .right, .left⟩,
  ⟨6, .zero, .one, .left, .left⟩,
  ⟨4, .zero, .zero, .left, .left⟩,
  ⟨3, .one, .one, .left, .right⟩,
  ⟨3, .one, .blank, .stay, .right⟩,
  ⟨5, .blank, .blank, .stay, .stay⟩,
  ⟨4, .blank, .zero, .stay, .stay⟩,
  ⟨6, .one, .zero, .right, .stay⟩,
  ⟨1, .one, .zero, .right, .right⟩,
  ⟨2, .blank, .one, .stay, .left⟩,
  ⟨2, .blank, .one, .right, .right⟩,
  ⟨3, .blank, .zero, .stay, .right⟩,
  ⟨4, .blank, .zero, .stay, .right⟩,
  ⟨2, .zero, .one, .right, .left⟩,
  ⟨5, .blank, .blank, .left, .right⟩,
  ⟨2, .zero, .one, .right, .stay⟩,
  ⟨4, .one, .zero, .left, .right⟩,
  ⟨2, .zero, .blank, .right, .left⟩,
  ⟨6, .zero, .one, .right, .stay⟩,
  ⟨6, .one, .zero, .stay, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
