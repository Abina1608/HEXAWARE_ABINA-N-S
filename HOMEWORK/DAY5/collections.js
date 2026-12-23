// Task 3 – MongoDB Database and Collections
// Task 4 – MongoDB Schema Validation
// Code transcribed from HOMEWORK5.docx

// TASK 3: CREATE OR SELECT DATABASE
use TMS_DB

// CREATE THREE COLLECTIONS
db.createCollection("course_content")
db.createCollection("learner_feedback")
db.createCollection("activity_log")

// TASK 4: CREATE COLLECTION WITH JSON SCHEMA VALIDATION
db.createCollection("validated_feedback", {
    validator: {
        $jsonSchema: {
            bsonType: "object",
            required: ["learner_id", "rating", "feedback"],
            properties: {
                learner_id: {
                    bsonType: "int",
                    description: "Learner ID must be an integer"
                },
                rating: {
                    bsonType: "int",
                    minimum: 1,
                    maximum: 5,
                    description: "Rating must be an integer between 1 and 5"
                },
                feedback: {
                    bsonType: "string",
                    description: "Feedback must be a string"
                }
            }
        }
    }
})
