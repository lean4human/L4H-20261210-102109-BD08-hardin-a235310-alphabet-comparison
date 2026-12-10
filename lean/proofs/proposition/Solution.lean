-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S3.Combinatorics.TraceAvoidingArrays.Recurrence.HardinA235280A235310Alphabet

open D5.S3.Combinatorics.TraceAvoidingArrays.Recurrence.HardinA235280A235310Alphabet

theorem wishpool_solution : wishpool_target_prop := by
  intro n k hn hk
  simpa only [HardinA235310.C, HardinA235310.Legal, C, Legal] using a235310 n k hn hk
