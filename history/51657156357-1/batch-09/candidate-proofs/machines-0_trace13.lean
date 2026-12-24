import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨4, .zero, .zero, .stay, .stay⟩,
  ⟨1, .zero, .zero, .right, .stay⟩,
  ⟨4, .zero, .zero, .right, .left⟩,
  ⟨2, .one, .zero, .left, .left⟩,
  ⟨2, .blank, .zero, .stay, .left⟩,
  ⟨0, .one, .blank, .left, .right⟩,
  ⟨4, .one, .zero, .stay, .right⟩,
  ⟨4, .blank, .blank, .stay, .left⟩,
  ⟨0, .one, .one, .left, .right⟩,
  ⟨0, .zero, .zero, .right, .left⟩,
  ⟨2, .one, .zero, .stay, .right⟩,
  ⟨4, .one, .zero, .stay, .right⟩,
  ⟨5, .zero, .one, .left, .left⟩,
  ⟨4, .one, .zero, .right, .left⟩,
  ⟨5, .blank, .blank, .right, .stay⟩,
  ⟨5, .zero, .blank, .left, .stay⟩,
  ⟨5, .one, .one, .left, .right⟩,
  ⟨3, .one, .one, .stay, .left⟩,
  ⟨0, .one, .zero, .left, .left⟩,
  ⟨1, .blank, .one, .left, .stay⟩,
  ⟨1, .one, .blank, .right, .stay⟩,
  ⟨1, .one, .blank, .left, .left⟩,
  ⟨0, .blank, .blank, .right, .left⟩,
  ⟨2, .zero, .zero, .right, .stay⟩,
  ⟨2, .one, .zero, .left, .left⟩,
  ⟨1, .blank, .one, .left, .stay⟩,
  ⟨0, .blank, .one, .stay, .right⟩,
  ⟨1, .zero, .one, .right, .left⟩,
  ⟨5, .zero, .one, .right, .right⟩,
  ⟨4, .blank, .zero, .stay, .left⟩,
  ⟨1, .blank, .blank, .right, .left⟩,
  ⟨1, .zero, .one, .stay, .left⟩,
  ⟨4, .zero, .zero, .stay, .stay⟩,
  ⟨0, .one, .blank, .stay, .left⟩,
  ⟨4, .one, .zero, .right, .stay⟩,
  ⟨1, .one, .one, .stay, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
