# Sliding Window Technique

def sliding_window(attendance, k):
    n = len(attendance)
    if k <= 0 or k > n:
        return None, [], None

    window_sum = sum(attendance[i] for i in range(k))
    max_sum = window_sum
    max_start = 0
    averages = [window_sum / k]

    for i in range(k, n):
        window_sum = window_sum - attendance[i - k] + attendance[i]
        averages.append(window_sum / k)
        if window_sum > max_sum:
            max_sum = window_sum
            max_start = i - k + 1

    return max_sum, averages, max_start

attendance = [80, 90, 70, 85, 95, 75, 100]
k = 3
max_sum, averages, start = sliding_window(attendance, k)
if max_sum is None:
    print("Invalid window size")
else:
    for i, avg in enumerate(averages):
        print(f"Days {i + 1}-{i + k}: {avg:.2f}%")
    print("Maximum total attendance:", max_sum)
    print(f"Maximum average: {max_sum / k:.2f}%")
    print("Best days:", start + 1, "to", start + k)


