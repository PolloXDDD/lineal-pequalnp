import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨2, .one, .zero, .right, .stay⟩,
  ⟨0, .blank, .one, .stay, .right⟩,
  ⟨0, .zero, .blank, .right, .right⟩,
  ⟨1, .blank, .blank, .right, .stay⟩,
  ⟨4, .zero, .zero, .left, .right⟩,
  ⟨5, .one, .zero, .left, .right⟩,
  ⟨0, .zero, .one, .stay, .left⟩,
  ⟨4, .zero, .blank, .right, .stay⟩,
  ⟨2, .blank, .zero, .right, .right⟩,
  ⟨5, .zero, .blank, .stay, .stay⟩,
  ⟨0, .blank, .zero, .stay, .left⟩,
  ⟨4, .blank, .one, .left, .left⟩,
  ⟨4, .one, .one, .stay, .left⟩,
  ⟨2, .one, .blank, .stay, .right⟩,
  ⟨2, .zero, .blank, .stay, .left⟩,
  ⟨1, .one, .blank, .stay, .right⟩,
  ⟨2, .blank, .blank, .left, .left⟩,
  ⟨1, .zero, .one, .stay, .left⟩,
  ⟨4, .zero, .blank, .right, .stay⟩,
  ⟨5, .one, .zero, .stay, .right⟩,
  ⟨5, .zero, .one, .stay, .right⟩,
  ⟨4, .zero, .blank, .right, .right⟩,
  ⟨2, .one, .blank, .stay, .stay⟩,
  ⟨3, .blank, .one, .right, .left⟩,
  ⟨3, .blank, .one, .right, .right⟩,
  ⟨1, .zero, .blank, .left, .stay⟩,
  ⟨4, .one, .zero, .right, .stay⟩,
  ⟨3, .zero, .one, .right, .right⟩,
  ⟨1, .zero, .one, .stay, .stay⟩,
  ⟨2, .blank, .zero, .stay, .stay⟩,
  ⟨4, .one, .blank, .left, .left⟩,
  ⟨2, .blank, .blank, .left, .left⟩,
  ⟨3, .blank, .one, .right, .right⟩,
  ⟨4, .one, .one, .stay, .left⟩,
  ⟨4, .zero, .blank, .right, .left⟩,
  ⟨0, .blank, .blank, .right, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
