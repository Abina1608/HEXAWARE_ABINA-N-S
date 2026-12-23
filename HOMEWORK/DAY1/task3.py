#The TMS application must identify learners enrolled multiple times in the same course.
def find_duplicate_enrollments(enrollments):

    seen = set()
    duplicates = set()

    for enrollment in enrollments:

        if enrollment in seen:
            duplicates.add(enrollment)

        else:
            seen.add(enrollment)

    return list(duplicates)


enrollments = [
    (101, "Python"),
    (102, "Java"),
    (103, "Python"),
    (101, "Python"),
    (104, "SQL"),
    (102, "Java"),
    (105, "Python")
]

print("Duplicate Enrollments:")
print(find_duplicate_enrollments(enrollments))