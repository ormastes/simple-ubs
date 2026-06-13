/-
  UBS — Formal verification target: the balanced-ledger invariant.

  This is the Lean 4 statement of the property the runtime check in
  `src/kernel/projection.spl` (`balances`) approximates. The design target is to
  *prove* it for the ledger projection rather than test it: every journal entry's
  signed lines sum to zero, so debits always equal credits.

  Money here is modelled as a signed integer in minor units of a single currency
  (a per-currency sub-entry, matching the projection's same-currency assumption).
-/

namespace UBS

/-- A signed posting: the amount in minor units against an account id. -/
structure JournalLine where
  account : Nat
  amount  : Int

/-- A journal entry is a list of signed lines. -/
structure JournalEntry where
  id    : Nat
  lines : List JournalLine

/-- Signed sum of an entry's lines (Σ debits − Σ credits). -/
def entrySum (e : JournalEntry) : Int :=
  (e.lines.map (fun l => l.amount)).foldl (· + ·) 0

/-- An entry balances iff its signed line sum is zero. -/
def balances (e : JournalEntry) : Prop :=
  entrySum e = 0

/-- Helper: build a balanced two-line entry (a debit and its matching credit). -/
def mkTransfer (id from_ to : Nat) (amt : Int) : JournalEntry :=
  { id := id, lines := [⟨from_, amt⟩, ⟨to, -amt⟩] }

/-- THEOREM (target): a debit and its matching credit always balance.
    A worked instance of the general invariant; the full proof generalises over
    well-formed double-entry postings. -/
theorem transfer_balances (id from_ to : Nat) (amt : Int) :
    balances (mkTransfer id from_ to amt) := by
  unfold balances entrySum mkTransfer
  simp only [List.map_cons, List.map_nil, List.foldl_cons, List.foldl_nil]
  omega

/-- The empty entry is trivially balanced (matches `balances` on no lines). -/
theorem empty_balances (id : Nat) :
    balances { id := id, lines := [] } := by
  unfold balances entrySum
  simp

end UBS
