// Task 4 – Run these commands separately after collections.js
// Valid document: should be inserted successfully.
db.validated_feedback.insertOne({
    learner_id: NumberInt(101),
    rating: NumberInt(5),
    feedback: "Excellent training"
})

// Invalid document: expected to fail because rating is greater than 5.
// Run separately to capture the validation error.
db.validated_feedback.insertOne({
    learner_id: NumberInt(102),
    rating: NumberInt(8),
    feedback: "Good training"
})

// Display the collection documents.
db.validated_feedback.find()
