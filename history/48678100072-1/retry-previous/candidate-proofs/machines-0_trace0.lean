import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨4, .blank, .one, .stay, .stay⟩,
  ⟨2, .zero, .zero, .right, .right⟩,
  ⟨4, .blank, .blank, .right, .stay⟩,
  ⟨1, .zero, .one, .right, .right⟩,
  ⟨5, .zero, .one, .right, .stay⟩,
  ⟨4, .blank, .zero, .stay, .stay⟩,
  ⟨4, .one, .blank, .right, .right⟩,
  ⟨5, .zero, .blank, .right, .stay⟩,
  ⟨3, .zero, .blank, .right, .right⟩,
  ⟨0, .blank, .one, .stay, .right⟩,
  ⟨0, .blank, .one, .right, .left⟩,
  ⟨4, .blank, .blank, .left, .right⟩,
  ⟨0, .blank, .one, .right, .stay⟩,
  ⟨5, .blank, .zero, .right, .stay⟩,
  ⟨4, .zero, .blank, .right, .left⟩,
  ⟨1, .blank, .zero, .stay, .right⟩,
  ⟨5, .zero, .one, .right, .stay⟩,
  ⟨2, .one, .blank, .left, .right⟩,
  ⟨1, .one, .zero, .stay, .stay⟩,
  ⟨5, .one, .blank, .right, .right⟩,
  ⟨4, .zero, .zero, .right, .left⟩,
  ⟨3, .blank, .blank, .left, .stay⟩,
  ⟨2, .zero, .zero, .stay, .left⟩,
  ⟨3, .zero, .one, .right, .stay⟩,
  ⟨2, .zero, .one, .left, .left⟩,
  ⟨4, .zero, .zero, .left, .left⟩,
  ⟨5, .zero, .one, .stay, .left⟩,
  ⟨4, .blank, .zero, .stay, .stay⟩,
  ⟨0, .blank, .one, .stay, .left⟩,
  ⟨5, .one, .zero, .left, .right⟩,
  ⟨2, .zero, .zero, .right, .left⟩,
  ⟨3, .zero, .zero, .stay, .left⟩,
  ⟨2, .one, .one, .right, .left⟩,
  ⟨4, .one, .blank, .stay, .stay⟩,
  ⟨5, .blank, .one, .right, .stay⟩,
  ⟨4, .one, .zero, .right, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
