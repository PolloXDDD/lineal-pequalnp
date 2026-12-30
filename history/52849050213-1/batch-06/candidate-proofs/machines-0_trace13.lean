import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨4, .blank, .one, .left, .right⟩,
  ⟨2, .blank, .blank, .left, .right⟩,
  ⟨0, .zero, .one, .left, .left⟩,
  ⟨3, .zero, .one, .right, .right⟩,
  ⟨1, .one, .one, .stay, .stay⟩,
  ⟨4, .zero, .blank, .left, .stay⟩,
  ⟨4, .one, .blank, .stay, .right⟩,
  ⟨4, .zero, .zero, .left, .stay⟩,
  ⟨1, .blank, .zero, .stay, .stay⟩,
  ⟨5, .one, .zero, .right, .left⟩,
  ⟨1, .one, .blank, .left, .stay⟩,
  ⟨1, .one, .blank, .right, .left⟩,
  ⟨2, .zero, .zero, .right, .right⟩,
  ⟨2, .zero, .zero, .stay, .stay⟩,
  ⟨2, .zero, .zero, .right, .stay⟩,
  ⟨3, .zero, .one, .stay, .right⟩,
  ⟨3, .one, .zero, .right, .left⟩,
  ⟨0, .one, .zero, .stay, .stay⟩,
  ⟨3, .blank, .blank, .left, .stay⟩,
  ⟨2, .blank, .blank, .stay, .stay⟩,
  ⟨4, .zero, .zero, .stay, .stay⟩,
  ⟨2, .blank, .zero, .left, .stay⟩,
  ⟨0, .zero, .blank, .stay, .right⟩,
  ⟨4, .zero, .zero, .right, .left⟩,
  ⟨4, .blank, .one, .stay, .left⟩,
  ⟨5, .zero, .one, .right, .right⟩,
  ⟨0, .blank, .blank, .right, .stay⟩,
  ⟨0, .one, .blank, .left, .right⟩,
  ⟨5, .one, .one, .left, .right⟩,
  ⟨3, .one, .blank, .stay, .right⟩,
  ⟨4, .one, .blank, .left, .right⟩,
  ⟨4, .zero, .blank, .stay, .right⟩,
  ⟨2, .zero, .zero, .right, .left⟩,
  ⟨4, .blank, .zero, .right, .left⟩,
  ⟨0, .one, .blank, .left, .left⟩,
  ⟨0, .one, .blank, .stay, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
