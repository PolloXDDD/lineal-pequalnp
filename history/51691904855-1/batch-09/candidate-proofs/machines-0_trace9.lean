import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨3, .zero, .blank, .right, .stay⟩,
  ⟨2, .one, .one, .right, .stay⟩,
  ⟨3, .one, .blank, .stay, .stay⟩,
  ⟨2, .zero, .blank, .right, .left⟩,
  ⟨4, .blank, .one, .stay, .stay⟩,
  ⟨4, .blank, .blank, .left, .right⟩,
  ⟨5, .blank, .zero, .stay, .stay⟩,
  ⟨1, .zero, .one, .stay, .right⟩,
  ⟨5, .one, .one, .left, .left⟩,
  ⟨4, .zero, .blank, .left, .right⟩,
  ⟨2, .blank, .blank, .left, .left⟩,
  ⟨2, .zero, .blank, .right, .right⟩,
  ⟨2, .zero, .blank, .right, .left⟩,
  ⟨4, .one, .one, .stay, .left⟩,
  ⟨0, .zero, .blank, .stay, .stay⟩,
  ⟨0, .blank, .zero, .right, .left⟩,
  ⟨4, .blank, .one, .right, .left⟩,
  ⟨3, .one, .one, .stay, .left⟩,
  ⟨2, .zero, .blank, .right, .stay⟩,
  ⟨2, .one, .one, .stay, .right⟩,
  ⟨2, .zero, .blank, .right, .left⟩,
  ⟨4, .blank, .one, .stay, .left⟩,
  ⟨0, .zero, .blank, .right, .left⟩,
  ⟨2, .zero, .one, .stay, .right⟩,
  ⟨2, .one, .blank, .stay, .right⟩,
  ⟨3, .one, .one, .stay, .left⟩,
  ⟨0, .zero, .one, .stay, .right⟩,
  ⟨1, .blank, .zero, .right, .stay⟩,
  ⟨3, .blank, .one, .left, .stay⟩,
  ⟨0, .one, .blank, .stay, .right⟩,
  ⟨4, .blank, .blank, .right, .left⟩,
  ⟨0, .one, .zero, .left, .right⟩,
  ⟨4, .zero, .zero, .left, .stay⟩,
  ⟨0, .one, .zero, .stay, .left⟩,
  ⟨5, .zero, .blank, .stay, .stay⟩,
  ⟨4, .blank, .blank, .stay, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
