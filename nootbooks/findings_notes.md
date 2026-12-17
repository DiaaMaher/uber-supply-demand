## Findings notes 

### 1. Overall performance 
- Trip Completed: 2831 requests (42.0%)
- Cancelled: 1264 (18.7%)
- No Cars Available: 2650 (39.3%)

### 2. Worst time slots 
| Pickup point | Worst time slot | Completion % | Cancelled | No cars |
|---|---|---|---|---|
| Airport | Evening Rush | 20.7% | 106 | 1321 |
| City | Morning Rush | 28.1% | 820 | 385 |

### 3. Main failure type per problem slot
- Airport, Evening Rush: mostly **no cars** (1,321 vs 106 cancelled) → cause: due to cancelled request and mainly because tehre is no enough drivers
nearby at that time.
- City, Morning Rush: mostly **cancelled** (820 vs 385 no cars) → cause: due to high rate of cancelled request (drivers decline unattractive trips) and because there is now enough drivers nearby at that time.

### 4. Demand vs supply gap per hour
| Pickup point | Problem hours | Demand | Completed | Gap | Gap % |
|---|---|---|---|---|---|
| Airport | 17:00-21:00 | 1,800 | 373 | 1,427 | 79.3% |
| City | 05:00-09:00 | 1,677 | 472 | 1,205 | 71.9% |

- Airport: the biggest gaps fall in the **evening hours (17-21)**.
- City: the biggest gaps fall in the **morning hours (5-9)**.
- This confirms the time-slot results in section 2, now at hour level: the same slots and locations come out as the worst.
- These are the hours and locations where the most riders went unserved.

### 5. Worst single hours 
- Airport: hour 18 with 324 failed requests
- City: hour 8 with 262 failed requests
