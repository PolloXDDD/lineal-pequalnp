import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨0, .one, .one, .right, .stay⟩,
  ⟨5, .one, .blank, .stay, .left⟩,
  ⟨5, .blank, .blank, .stay, .stay⟩,
  ⟨3, .blank, .one, .stay, .left⟩,
  ⟨3, .zero, .blank, .stay, .right⟩,
  ⟨4, .one, .zero, .left, .stay⟩,
  ⟨0, .one, .zero, .stay, .left⟩,
  ⟨4, .blank, .blank, .left, .stay⟩,
  ⟨2, .one, .zero, .left, .right⟩,
  ⟨2, .zero, .blank, .right, .left⟩,
  ⟨3, .one, .one, .stay, .stay⟩,
  ⟨0, .zero, .one, .stay, .stay⟩,
  ⟨3, .one, .zero, .right, .stay⟩,
  ⟨2, .one, .zero, .right, .left⟩,
  ⟨0, .one, .blank, .right, .left⟩,
  ⟨5, .blank, .blank, .stay, .stay⟩,
  ⟨0, .blank, .zero, .stay, .stay⟩,
  ⟨3, .zero, .blank, .left, .left⟩,
  ⟨3, .one, .zero, .right, .right⟩,
  ⟨2, .blank, .zero, .right, .stay⟩,
  ⟨3, .zero, .blank, .stay, .left⟩,
  ⟨2, .blank, .zero, .left, .left⟩,
  ⟨4, .zero, .blank, .stay, .left⟩,
  ⟨4, .one, .zero, .left, .right⟩,
  ⟨4, .one, .one, .left, .right⟩,
  ⟨2, .zero, .blank, .right, .stay⟩,
  ⟨3, .one, .blank, .left, .right⟩,
  ⟨1, .zero, .blank, .right, .left⟩,
  ⟨2, .one, .blank, .right, .left⟩,
  ⟨0, .one, .one, .right, .left⟩,
  ⟨4, .one, .zero, .right, .stay⟩,
  ⟨4, .zero, .zero, .right, .stay⟩,
  ⟨0, .zero, .blank, .left, .right⟩,
  ⟨4, .blank, .zero, .right, .stay⟩,
  ⟨5, .one, .zero, .left, .right⟩,
  ⟨4, .zero, .one, .stay, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
