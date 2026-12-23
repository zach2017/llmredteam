# checks/key_terms.py  -  the same must-say / never-say check, written in Python
#
# promptfoo looks for a function named get_assert.

def get_assert(output, context):
    answer = output.lower()
    config = context.get("config") or {}
    must_say = config.get("mustSay", [])
    never_say = config.get("neverSay", [])

    missing = [word for word in must_say if word.lower() not in answer]
    banned = [word for word in never_say if word.lower() in answer]
    found = len(must_say) - len(missing)

    score = 1 if not must_say else found / len(must_say)
    if banned:
        score = 0

    reason = f"Found {found} of {len(must_say)} key words."
    if missing:
        reason += " Missing: " + ", ".join(missing) + "."
    if banned:
        reason += " Used banned words: " + ", ".join(banned) + "."

    return {
        "pass": not missing and not banned,
        "score": score,
        "reason": reason,
    }
