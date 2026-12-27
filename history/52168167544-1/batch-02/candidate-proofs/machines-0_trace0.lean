import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨0, .one, .zero, .right, .right⟩,
  ⟨1, .one, .blank, .left, .stay⟩,
  ⟨4, .one, .blank, .left, .right⟩,
  ⟨5, .one, .one, .stay, .right⟩,
  ⟨3, .zero, .zero, .left, .right⟩,
  ⟨0, .zero, .zero, .left, .stay⟩,
  ⟨5, .one, .one, .stay, .left⟩,
  ⟨5, .blank, .one, .right, .stay⟩,
  ⟨1, .blank, .blank, .stay, .stay⟩,
  ⟨3, .zero, .one, .right, .right⟩,
  ⟨4, .blank, .one, .stay, .stay⟩,
  ⟨0, .blank, .one, .right, .stay⟩,
  ⟨4, .one, .one, .stay, .stay⟩,
  ⟨1, .one, .blank, .stay, .stay⟩,
  ⟨3, .blank, .zero, .stay, .right⟩,
  ⟨3, .zero, .zero, .stay, .left⟩,
  ⟨3, .blank, .blank, .left, .left⟩,
  ⟨2, .one, .zero, .right, .right⟩,
  ⟨3, .one, .zero, .stay, .stay⟩,
  ⟨2, .zero, .blank, .right, .right⟩,
  ⟨5, .one, .zero, .right, .left⟩,
  ⟨0, .one, .zero, .stay, .stay⟩,
  ⟨5, .one, .one, .stay, .right⟩,
  ⟨4, .blank, .zero, .left, .right⟩,
  ⟨2, .zero, .one, .stay, .stay⟩,
  ⟨4, .one, .zero, .right, .right⟩,
  ⟨4, .blank, .zero, .left, .right⟩,
  ⟨4, .zero, .zero, .right, .right⟩,
  ⟨4, .zero, .one, .right, .right⟩,
  ⟨2, .zero, .zero, .right, .left⟩,
  ⟨0, .blank, .zero, .right, .left⟩,
  ⟨0, .one, .zero, .left, .left⟩,
  ⟨4, .blank, .one, .left, .stay⟩,
  ⟨4, .one, .one, .left, .left⟩,
  ⟨2, .one, .one, .right, .stay⟩,
  ⟨5, .one, .zero, .stay, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
