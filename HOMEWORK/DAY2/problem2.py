#Hashing
learner_ids = [101, 102, 103, 104, 102, 105, 103, 106]
seen = set()
duplicates = set()
for learner_id in learner_ids:
    if learner_id in seen:
        duplicates.add(learner_id)
    else:
        seen.add(learner_id)
print("Duplicate IDs:", sorted(duplicates))

learners = {
    101: "Arun", 102: "Priya", 103: "Kumar",
    104: "Divya", 105: "Rahul", 106: "Meena"
}
print("Learners:", learners)

key = 103
print("Search:", learners.get(key, "Not found"))

update_id = 102
if update_id in learners:
    learners[update_id] = "Priyanka"
    print("Updated name:", learners[update_id])
else:
    print("Learner not found")

learner_list = list(learners.items())
print("Dictionary lookup:", learners.get(key, "Not found"))
result = "Not found"
for learner_id, name in learner_list:
    if learner_id == key:
        result = name
        break
print("List lookup:", result)

