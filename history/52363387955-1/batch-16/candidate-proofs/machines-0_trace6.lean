import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨4, .one, .one, .right, .stay⟩,
  ⟨3, .zero, .zero, .stay, .stay⟩,
  ⟨4, .zero, .blank, .stay, .stay⟩,
  ⟨2, .one, .blank, .left, .left⟩,
  ⟨5, .blank, .zero, .right, .left⟩,
  ⟨5, .zero, .zero, .right, .stay⟩,
  ⟨2, .blank, .zero, .right, .stay⟩,
  ⟨4, .one, .one, .stay, .stay⟩,
  ⟨3, .one, .zero, .left, .left⟩,
  ⟨1, .one, .blank, .right, .stay⟩,
  ⟨1, .zero, .one, .stay, .right⟩,
  ⟨5, .blank, .blank, .stay, .stay⟩,
  ⟨0, .blank, .blank, .stay, .stay⟩,
  ⟨0, .zero, .blank, .stay, .left⟩,
  ⟨4, .one, .zero, .right, .stay⟩,
  ⟨0, .one, .zero, .stay, .stay⟩,
  ⟨4, .blank, .one, .stay, .right⟩,
  ⟨1, .blank, .blank, .left, .right⟩,
  ⟨3, .one, .one, .right, .right⟩,
  ⟨2, .one, .zero, .stay, .right⟩,
  ⟨4, .blank, .blank, .stay, .right⟩,
  ⟨4, .zero, .zero, .stay, .stay⟩,
  ⟨4, .one, .zero, .stay, .left⟩,
  ⟨4, .zero, .zero, .stay, .right⟩,
  ⟨4, .blank, .zero, .right, .left⟩,
  ⟨1, .blank, .one, .left, .stay⟩,
  ⟨2, .blank, .blank, .left, .left⟩,
  ⟨1, .zero, .blank, .stay, .stay⟩,
  ⟨2, .zero, .one, .left, .right⟩,
  ⟨4, .blank, .one, .right, .stay⟩,
  ⟨0, .zero, .zero, .stay, .right⟩,
  ⟨1, .blank, .one, .right, .left⟩,
  ⟨3, .one, .zero, .right, .left⟩,
  ⟨1, .zero, .one, .stay, .right⟩,
  ⟨5, .one, .one, .left, .stay⟩,
  ⟨1, .zero, .zero, .right, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
