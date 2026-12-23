#The trainer wants to identify the highest-performing learners.
def sort_by_score(learners):

    result = learners.copy()

    for i in range(1, len(result)):

        key = result[i]
        j = i - 1

        while j >= 0 and result[j]["score"] < key["score"]:

            result[j + 1] = result[j]
            j = j - 1

        result[j + 1] = key

    return result


learners = [
    {"id": 101, "name": "Amit", "score": 75},
    {"id": 102, "name": "Neha", "score": 92},
    {"id": 103, "name": "Raj", "score": 68},
    {"id": 104, "name": "Priya", "score": 85},
    {"id": 105, "name": "Karan", "score": 92}
]

print("Learners Sorted by Score:")
print(sort_by_score(learners))