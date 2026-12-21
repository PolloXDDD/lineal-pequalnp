import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨4, .blank, .zero, .right, .left⟩,
  ⟨1, .zero, .one, .left, .left⟩,
  ⟨4, .one, .zero, .stay, .left⟩,
  ⟨3, .zero, .one, .left, .stay⟩,
  ⟨2, .zero, .one, .right, .stay⟩,
  ⟨0, .zero, .blank, .left, .right⟩,
  ⟨6, .blank, .blank, .left, .left⟩,
  ⟨0, .blank, .zero, .right, .stay⟩,
  ⟨6, .zero, .blank, .stay, .stay⟩,
  ⟨5, .blank, .blank, .stay, .left⟩,
  ⟨5, .one, .blank, .right, .left⟩,
  ⟨5, .blank, .zero, .right, .stay⟩,
  ⟨6, .one, .zero, .stay, .stay⟩,
  ⟨5, .zero, .blank, .stay, .left⟩,
  ⟨6, .one, .blank, .stay, .left⟩,
  ⟨5, .blank, .one, .stay, .stay⟩,
  ⟨5, .zero, .blank, .stay, .left⟩,
  ⟨0, .blank, .one, .stay, .stay⟩,
  ⟨1, .zero, .blank, .right, .right⟩,
  ⟨4, .blank, .one, .left, .right⟩,
  ⟨3, .blank, .blank, .right, .left⟩,
  ⟨1, .zero, .zero, .stay, .left⟩,
  ⟨4, .one, .blank, .right, .left⟩,
  ⟨4, .one, .blank, .stay, .right⟩,
  ⟨6, .one, .blank, .stay, .stay⟩,
  ⟨4, .one, .zero, .left, .left⟩,
  ⟨0, .zero, .one, .right, .stay⟩,
  ⟨3, .one, .blank, .right, .stay⟩,
  ⟨4, .blank, .one, .left, .right⟩,
  ⟨5, .one, .blank, .left, .right⟩,
  ⟨4, .one, .blank, .left, .stay⟩,
  ⟨2, .zero, .one, .right, .left⟩,
  ⟨4, .one, .zero, .left, .left⟩,
  ⟨1, .zero, .zero, .right, .stay⟩,
  ⟨5, .zero, .one, .left, .left⟩,
  ⟨6, .zero, .blank, .right, .left⟩,
  ⟨2, .one, .blank, .stay, .stay⟩,
  ⟨2, .zero, .blank, .stay, .left⟩,
  ⟨5, .one, .zero, .stay, .stay⟩,
  ⟨6, .blank, .blank, .left, .left⟩,
  ⟨0, .one, .zero, .stay, .right⟩,
  ⟨1, .zero, .zero, .right, .right⟩,
  ⟨6, .zero, .zero, .left, .stay⟩,
  ⟨4, .zero, .one, .stay, .left⟩,
  ⟨5, .zero, .one, .left, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
