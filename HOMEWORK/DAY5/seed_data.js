// Task 3 – MongoDB sample documents and CRUD operations
// Code transcribed from HOMEWORK5.docx

// INSERT DOCUMENTS INTO course_content USING insertMany()
db.course_content.insertMany([
    {
        content_id: 1,
        course_name: "Python Foundation",
        topic: "Introduction to Python",
        duration_hours: 3,
        difficulty: "Beginner",
        trainer: "Bhavna"
    },
    {
        content_id: 2,
        course_name: "Java Full Stack",
        topic: "Object Oriented Programming",
        duration_hours: 4,
        difficulty: "Intermediate",
        trainer: "Amit"
    },
    {
        content_id: 3,
        course_name: "Data Analytics",
        topic: "Data Visualization",
        duration_hours: 2,
        difficulty: "Beginner",
        trainer: "Neha"
    }
])

// INSERT DOCUMENTS INTO learner_feedback USING insertMany()
db.learner_feedback.insertMany([
    {
        feedback_id: 1,
        learner_id: 101,
        learner_name: "Swetha",
        course_name: "Python Foundation",
        rating: 5,
        feedback: "Excellent Training"
    },
    {
        feedback_id: 2,
        learner_id: 102,
        learner_name: "Priya",
        course_name: "Java Full Stack",
        rating: 4,
        feedback: "Good Teaching"
    },
    {
        feedback_id: 3,
        learner_id: 103,
        learner_name: "Ravi",
        course_name: "Data Analytics",
        rating: 3,
        feedback: "Average Training"
    }
])

// INSERT DOCUMENTS INTO activity_log USING insertMany()
db.activity_log.insertMany([
    {
        activity_id: 1,
        learner_id: 101,
        activity: "Course Registration",
        activity_date: ISODate("2026-12-14"),
        status: "Completed"
    },
    {
        activity_id: 2,
        learner_id: 102,
        activity: "Assignment Submission",
        activity_date: ISODate("2026-12-15"),
        status: "Completed"
    },
    {
        activity_id: 3,
        learner_id: 103,
        activity: "Assessment",
        activity_date: ISODate("2026-12-16"),
        status: "Pending"
    }
])

// INSERT ONE DOCUMENT USING insertOne()
db.course_content.insertOne({
    content_id: 4,
    course_name: "Python Foundation",
    topic: "Functions and Modules",
    duration_hours: 2,
    difficulty: "Beginner",
    trainer: "Bhavna"
})

// RETRIEVE ALL DOCUMENTS USING find()
db.course_content.find()
db.learner_feedback.find()
db.activity_log.find()

// RETRIEVE ONE DOCUMENT USING findOne()
db.course_content.findOne()
db.learner_feedback.findOne()
db.activity_log.findOne()

// APPLY FILTER USING $gt (GREATER THAN)
db.learner_feedback.find({
    rating: {$gt: 3}
})

// APPLY FILTER USING $lt (LESS THAN)
db.learner_feedback.find({
    rating: {$lt: 4}
})

// APPLY FILTER USING $eq (EQUAL TO)
db.activity_log.find({
    status: {$eq: "Completed"}
})

// UPDATE ONE DOCUMENT USING updateOne()
db.learner_feedback.updateOne(
    {learner_id: 101},
    {$set: {rating: 4}}
)

// UPDATE MULTIPLE DOCUMENTS USING updateMany()
db.activity_log.updateMany(
    {status: "Completed"},
    {$set: {status: "Verified"}}
)

// DELETE ONE DOCUMENT USING deleteOne()
db.course_content.deleteOne({
    content_id: 4
})

// DELETE MULTIPLE DOCUMENTS USING deleteMany()
db.activity_log.deleteMany({
    status: "Pending"
})

// DISPLAY FINAL COLLECTION RECORDS
db.course_content.find()
db.learner_feedback.find()
db.activity_log.find()

// DISPLAY ALL COLLECTIONS
show collections

// VERIFY CURRENT DATABASE
db
