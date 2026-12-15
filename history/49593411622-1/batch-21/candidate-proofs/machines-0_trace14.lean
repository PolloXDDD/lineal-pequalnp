import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨4, .zero, .blank, .right, .left⟩,
  ⟨6, .one, .blank, .left, .left⟩,
  ⟨0, .one, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .stay, .left⟩,
  ⟨2, .blank, .one, .right, .stay⟩,
  ⟨0, .zero, .blank, .right, .right⟩,
  ⟨1, .one, .zero, .left, .right⟩,
  ⟨4, .one, .blank, .left, .stay⟩,
  ⟨2, .one, .blank, .stay, .right⟩,
  ⟨5, .zero, .one, .left, .left⟩,
  ⟨1, .blank, .zero, .stay, .stay⟩,
  ⟨1, .one, .blank, .stay, .stay⟩,
  ⟨6, .one, .zero, .left, .stay⟩,
  ⟨1, .zero, .blank, .right, .stay⟩,
  ⟨6, .one, .blank, .stay, .stay⟩,
  ⟨4, .blank, .blank, .stay, .stay⟩,
  ⟨1, .blank, .one, .right, .left⟩,
  ⟨0, .one, .zero, .right, .left⟩,
  ⟨1, .zero, .one, .right, .left⟩,
  ⟨4, .one, .blank, .left, .left⟩,
  ⟨1, .zero, .blank, .left, .stay⟩,
  ⟨2, .blank, .zero, .stay, .right⟩,
  ⟨4, .blank, .blank, .stay, .stay⟩,
  ⟨2, .zero, .zero, .stay, .stay⟩,
  ⟨6, .one, .zero, .right, .left⟩,
  ⟨6, .one, .one, .stay, .stay⟩,
  ⟨4, .zero, .zero, .right, .right⟩,
  ⟨4, .zero, .blank, .left, .right⟩,
  ⟨3, .one, .blank, .right, .left⟩,
  ⟨1, .blank, .zero, .right, .right⟩,
  ⟨2, .zero, .blank, .left, .stay⟩,
  ⟨4, .one, .zero, .right, .right⟩,
  ⟨0, .blank, .blank, .right, .left⟩,
  ⟨1, .zero, .zero, .left, .right⟩,
  ⟨1, .zero, .zero, .right, .stay⟩,
  ⟨6, .zero, .zero, .stay, .stay⟩,
  ⟨1, .one, .one, .stay, .stay⟩,
  ⟨6, .blank, .zero, .right, .stay⟩,
  ⟨5, .one, .blank, .stay, .stay⟩,
  ⟨2, .zero, .zero, .left, .left⟩,
  ⟨4, .blank, .zero, .left, .stay⟩,
  ⟨0, .blank, .zero, .right, .left⟩,
  ⟨5, .one, .zero, .stay, .left⟩,
  ⟨4, .one, .blank, .left, .left⟩,
  ⟨6, .blank, .one, .right, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
