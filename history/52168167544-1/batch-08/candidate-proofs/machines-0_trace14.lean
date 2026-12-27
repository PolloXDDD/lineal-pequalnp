import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨0, .one, .zero, .left, .right⟩,
  ⟨0, .zero, .zero, .right, .right⟩,
  ⟨5, .one, .zero, .left, .right⟩,
  ⟨2, .zero, .blank, .stay, .left⟩,
  ⟨2, .zero, .blank, .stay, .stay⟩,
  ⟨4, .zero, .one, .stay, .right⟩,
  ⟨1, .blank, .one, .right, .stay⟩,
  ⟨1, .one, .one, .stay, .stay⟩,
  ⟨3, .blank, .one, .left, .left⟩,
  ⟨0, .one, .one, .right, .right⟩,
  ⟨2, .one, .one, .right, .stay⟩,
  ⟨2, .zero, .one, .stay, .right⟩,
  ⟨0, .zero, .one, .right, .left⟩,
  ⟨1, .zero, .one, .stay, .left⟩,
  ⟨0, .zero, .one, .right, .left⟩,
  ⟨4, .one, .one, .left, .stay⟩,
  ⟨2, .one, .blank, .right, .left⟩,
  ⟨4, .zero, .zero, .stay, .left⟩,
  ⟨4, .one, .blank, .left, .stay⟩,
  ⟨0, .zero, .one, .left, .right⟩,
  ⟨0, .blank, .blank, .stay, .stay⟩,
  ⟨5, .one, .one, .left, .right⟩,
  ⟨3, .blank, .one, .left, .stay⟩,
  ⟨1, .one, .blank, .left, .left⟩,
  ⟨3, .zero, .blank, .right, .stay⟩,
  ⟨4, .blank, .one, .right, .right⟩,
  ⟨4, .blank, .blank, .stay, .stay⟩,
  ⟨1, .blank, .one, .left, .stay⟩,
  ⟨5, .blank, .zero, .stay, .right⟩,
  ⟨3, .blank, .one, .stay, .right⟩,
  ⟨4, .blank, .zero, .stay, .left⟩,
  ⟨0, .zero, .blank, .stay, .stay⟩,
  ⟨4, .one, .one, .right, .right⟩,
  ⟨0, .zero, .zero, .left, .right⟩,
  ⟨4, .one, .zero, .right, .stay⟩,
  ⟨0, .zero, .zero, .right, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
