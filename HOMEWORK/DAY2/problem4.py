# Two-Pointer Technique

def two_sum(scores, target):
    left = 0
    right = len(scores) - 1
    while left < right:
        total = scores[left] + scores[right]
        if total == target:
            return left, right
        elif total < target:
            left += 1
        else:
            right -= 1
    return None

scores = [10, 20, 30, 40, 50, 60, 70]
target = 90
result = two_sum(scores, target)
if result is not None:
    i, j = result
    print("Scores:", scores[i], "and", scores[j])
    print("Indices:", i, "and", j)
    print("Positions:", i + 1, "and", j + 1)
else:
    print("No pair found")

