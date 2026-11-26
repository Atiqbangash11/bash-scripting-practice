
#!/bin/bash

# ==========================================
# Linux Authentication Log Analysis
# Author: Atiq
# Purpose: Practice grep, regex and awk
# ==========================================

# 1. Display failed login attempts
grep -Ei "Failed" auth.log

# 2. Display invalid user attempts
grep -Ei "Invalid" auth.log

# 3. Count total failed login attempts
grep -ci "failed" auth.log

# 4. Display successful login attempts
grep -i "accepted" auth.log

# 5. Extract usernames from failed login attempts
awk '$6 == "Failed" {print $9}' auth.log

# 6. Extract IP addresses using AWK
awk '$6 == "Failed" {print $11}' auth.log

# 7. Extract IP addresses using Regular Expressions
grep -Eo '[0-9]{1,3}(\.[0-9]{1,3}){3}' auth.log



